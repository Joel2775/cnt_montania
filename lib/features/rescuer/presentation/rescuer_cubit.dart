import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../climber/domain/position_point.dart';
import '../data/rescuer_repository_impl.dart';
import '../domain/rescuer_alert.dart';
import '../domain/weather_info.dart';

class RescuerState {
  const RescuerState({
    this.position,
    this.weather,
    this.latestAlert,
    this.weatherError,
    this.positionError,
    this.weatherLoading = false,
  });

  final PositionPoint? position;
  final WeatherInfo? weather;
  final RescuerAlert? latestAlert;
  final String? weatherError;
  final String? positionError;
  final bool weatherLoading;

  RescuerState copyWith({
    PositionPoint? position,
    WeatherInfo? weather,
    RescuerAlert? latestAlert,
    String? weatherError,
    String? positionError,
    bool? weatherLoading,
    bool clearWeather = false,
    bool clearAlert = false,
    bool clearWeatherError = false,
    bool clearPositionError = false,
  }) {
    return RescuerState(
      position: position ?? this.position,
      weather: clearWeather ? null : weather ?? this.weather,
      latestAlert: clearAlert ? null : latestAlert ?? this.latestAlert,
      weatherError: clearWeatherError
          ? null
          : weatherError ?? this.weatherError,
      positionError: clearPositionError
          ? null
          : positionError ?? this.positionError,
      weatherLoading: weatherLoading ?? this.weatherLoading,
    );
  }
}

class RescuerCubit extends Cubit<RescuerState> {
  RescuerCubit(this._repository) : super(const RescuerState());

  final RescuerRepositoryImpl _repository;
  StreamSubscription<PositionPoint?>? _positionSubscription;
  StreamSubscription<List<RescuerAlert>>? _alertSubscription;

  void start() {
    if (!_repository.isConfigured) return;
    _loadLatestPosition();
    _positionSubscription = _repository.watchPosition().listen(
      (position) {
        if (position != null) _updatePosition(position);
      },
      onError: (Object error) => emit(
        state.copyWith(positionError: 'Error al recibir la posición: $error'),
      ),
    );
    _alertSubscription = _repository.watchAlerts().listen(
      (alerts) {
        if (alerts.isEmpty || alerts.first.status != 'alerta') {
          emit(state.copyWith(clearAlert: true));
        } else {
          emit(state.copyWith(latestAlert: alerts.first));
        }
      },
      onError: (Object error) => emit(
        state.copyWith(positionError: 'Error al recibir alertas: $error'),
      ),
    );
  }

  Future<void> _loadLatestPosition() async {
    try {
      final position = await _repository.latestPosition();
      if (position != null && !isClosed) _updatePosition(position);
    } catch (error) {
      if (!isClosed) {
        emit(
          state.copyWith(
            positionError: 'No se pudo cargar la posición: $error',
          ),
        );
      }
    }
  }

  void _updatePosition(PositionPoint position) {
    final previous = state.position;
    if (previous?.latitude == position.latitude &&
        previous?.longitude == position.longitude) {
      return;
    }
    emit(
      state.copyWith(
        position: position,
        clearPositionError: true,
        clearWeather: true,
      ),
    );
    unawaited(refreshWeather());
  }

  Future<void> refreshWeather() async {
    final position = state.position;
    if (position == null) return;
    emit(
      state.copyWith(
        weatherLoading: true,
        clearWeatherError: true,
        clearWeather: true,
      ),
    );
    try {
      final weather = await _repository.getWeather(position);
      if (!isClosed) emit(state.copyWith(weather: weather));
    } catch (error) {
      if (!isClosed) {
        emit(state.copyWith(weatherError: 'No se pudo obtener el clima'));
      }
    } finally {
      if (!isClosed) emit(state.copyWith(weatherLoading: false));
    }
  }

  @override
  Future<void> close() async {
    await _positionSubscription?.cancel();
    await _alertSubscription?.cancel();
    return super.close();
  }
}
