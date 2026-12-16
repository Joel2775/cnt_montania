import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_constants.dart';
import '../data/climber_repository_impl.dart';
import '../data/location_datasource.dart';
import '../domain/fall_event.dart';
import '../domain/fall_thresholds.dart';
import '../domain/position_point.dart';

enum ClimberFallStatus {
  idle,
  countdown,
  alerting,
  alertFailed,
  canceled,
  alerted,
}

class ClimberState {
  const ClimberState({
    this.simulated = false,
    this.acceleration = AppConstants.gravityMetersPerSecondSquared,
    this.position,
    this.locationMessage,
    this.errorMessage,
    this.fallStatus = ClimberFallStatus.idle,
    this.secondsRemaining = AppConstants.fallCountdownSeconds,
  });

  final bool simulated;
  final double acceleration;
  final PositionPoint? position;
  final String? locationMessage;
  final String? errorMessage;
  final ClimberFallStatus fallStatus;
  final int secondsRemaining;

  ClimberState copyWith({
    bool? simulated,
    double? acceleration,
    PositionPoint? position,
    String? locationMessage,
    String? errorMessage,
    bool clearError = false,
    ClimberFallStatus? fallStatus,
    int? secondsRemaining,
  }) {
    return ClimberState(
      simulated: simulated ?? this.simulated,
      acceleration: acceleration ?? this.acceleration,
      position: position ?? this.position,
      locationMessage: locationMessage ?? this.locationMessage,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      fallStatus: fallStatus ?? this.fallStatus,
      secondsRemaining: secondsRemaining ?? this.secondsRemaining,
    );
  }
}

class ClimberCubit extends Cubit<ClimberState> {
  ClimberCubit(this._repository) : super(const ClimberState());

  final ClimberRepositoryImpl _repository;
  StreamSubscription<double>? _accelerometerSubscription;
  StreamSubscription<PositionPoint>? _positionSubscription;
  Timer? _countdown;
  DateTime? _freeFallAt;
  String _activeFallSource = 'real';
  bool _closed = false;

  void start() {
    _listenToAcceleration();
    _listenToPositions();
  }

  void _listenToAcceleration() {
    _accelerometerSubscription?.cancel();
    _accelerometerSubscription = _repository
        .accelerationReadings(simulated: state.simulated)
        .listen(
          _handleReading,
          onError: (Object error) {
            if (!_closed) {
              emit(
                state.copyWith(errorMessage: 'Error del acelerómetro: $error'),
              );
            }
          },
        );
    if (state.simulated) {
      _repository.setSimulatedValue(state.acceleration);
    }
  }

  void _listenToPositions() {
    _positionSubscription = _repository.watchPositions().listen(
      (position) => _savePosition(position),
      onError: (Object error) {
        if (_closed) return;
        final message = error is LocationPermissionException
            ? error.message
            : 'No fue posible obtener o compartir la ubicación: $error';
        emit(state.copyWith(locationMessage: message));
      },
    );
  }

  Future<void> _savePosition(PositionPoint position) async {
    if (_closed) return;
    emit(
      state.copyWith(
        position: position,
        locationMessage:
            'Última posición: ${position.latitude.toStringAsFixed(5)}, '
            '${position.longitude.toStringAsFixed(5)}',
      ),
    );
    if (!_repository.isConfigured) return;
    try {
      await _repository.savePosition(position);
    } catch (error) {
      if (!_closed) {
        emit(
          state.copyWith(
            errorMessage: 'No se pudo guardar la posición: $error',
          ),
        );
      }
    }
  }

  void setSimulated(bool simulated) {
    if (simulated == state.simulated) return;
    _freeFallAt = null;
    emit(
      state.copyWith(
        simulated: simulated,
        acceleration: simulated
            ? _repository.simulatedValue
            : AppConstants.gravityMetersPerSecondSquared,
        clearError: true,
      ),
    );
    _listenToAcceleration();
  }

  void setSimulatedReading(double value) {
    if (!state.simulated) return;
    emit(state.copyWith(acceleration: value));
    _repository.setSimulatedValue(value);
  }

  void clearError() => emit(state.copyWith(clearError: true));

  Future<void> simulateFall() async {
    if (!state.simulated) setSimulated(true);
    await Future<void>.delayed(Duration.zero);
    await _repository.simulateFall();
  }

  void _handleReading(double value) {
    if (_closed) return;
    emit(state.copyWith(acceleration: value, clearError: true));

    final now = DateTime.now();
    if (value < FallThresholds.freeFall) {
      _freeFallAt = now;
      return;
    }
    final freeFallAt = _freeFallAt;
    if (freeFallAt != null &&
        now.difference(freeFallAt) < FallThresholds.impactWindow &&
        value > FallThresholds.impact) {
      _freeFallAt = null;
      _startCountdown(state.simulated ? 'simulado' : 'real');
    }
  }

  void _startCountdown(String source) {
    if (state.fallStatus == ClimberFallStatus.countdown ||
        state.fallStatus == ClimberFallStatus.alerting ||
        state.fallStatus == ClimberFallStatus.alerted) {
      return;
    }
    _countdown?.cancel();
    _activeFallSource = source;
    emit(
      state.copyWith(
        fallStatus: ClimberFallStatus.countdown,
        secondsRemaining: AppConstants.fallCountdownSeconds,
      ),
    );
    _countdown = Timer.periodic(const Duration(seconds: 1), (_) {
      final seconds = state.secondsRemaining - 1;
      if (seconds <= 0) {
        _countdown?.cancel();
        emit(
          state.copyWith(
            fallStatus: ClimberFallStatus.alerting,
            secondsRemaining: 0,
          ),
        );
        unawaited(_reportFall());
      } else {
        emit(
          state.copyWith(
            fallStatus: ClimberFallStatus.countdown,
            secondsRemaining: seconds,
          ),
        );
      }
    });
  }

  Future<void> _reportFall() async {
    if (_closed) return;
    if (!_repository.isConfigured) {
      emit(
        state.copyWith(
          fallStatus: ClimberFallStatus.alertFailed,
          errorMessage:
              'La alerta no se guardó porque Supabase no está configurado.',
        ),
      );
      return;
    }
    try {
      await _repository.reportFall(
        FallEvent(
          status: FallEventStatus.alert,
          source: _activeFallSource,
          position: state.position,
        ),
      );
      if (_closed) return;
      emit(state.copyWith(fallStatus: ClimberFallStatus.alerted));
      try {
        await _repository.publishFallAlert();
      } catch (error) {
        if (!_closed) {
          emit(
            state.copyWith(
              errorMessage:
                  'La alerta se guardó, pero no se publicó en el chat: $error',
            ),
          );
        }
      }
    } catch (error) {
      if (!_closed) {
        emit(
          state.copyWith(
            fallStatus: ClimberFallStatus.alertFailed,
            errorMessage: 'No se pudo guardar la alerta: $error',
          ),
        );
      }
    }
  }

  Future<void> confirmSafe() async {
    _countdown?.cancel();
    emit(state.copyWith(fallStatus: ClimberFallStatus.canceled));
    if (!_repository.isConfigured) {
      emit(
        state.copyWith(
          errorMessage:
              'El mensaje no se envió porque Supabase no está configurado.',
        ),
      );
      return;
    }
    try {
      await _repository.reportSafe();
    } catch (error) {
      if (!_closed) {
        emit(
          state.copyWith(
            errorMessage: 'No se pudo enviar la confirmación: $error',
          ),
        );
      }
    }
  }

  @override
  Future<void> close() async {
    _closed = true;
    _countdown?.cancel();
    await _accelerometerSubscription?.cancel();
    await _positionSubscription?.cancel();
    await _repository.dispose();
    await super.close();
  }
}
