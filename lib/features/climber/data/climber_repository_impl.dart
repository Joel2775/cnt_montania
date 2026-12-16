import '../../../core/supabase/supabase_client.dart';
import '../../../core/constants/app_constants.dart';
import '../../chat/data/chat_repository_impl.dart';
import '../domain/fall_event.dart';
import '../domain/position_point.dart';
import 'accelerometer_datasource.dart';
import 'location_datasource.dart';

class ClimberRepositoryImpl {
  const ClimberRepositoryImpl(
    this._accelerometer,
    this._location,
    this._supabase,
    this._chat,
  );

  final AccelerometerDataSource _accelerometer;
  final LocationDataSource _location;
  final AppSupabaseClient _supabase;
  final ChatRepositoryImpl _chat;

  bool get isConfigured => _supabase.isConfigured;

  Stream<double> accelerationReadings({required bool simulated}) => simulated
      ? _accelerometer.simulatedReadings
      : _accelerometer.realReadings;

  double get simulatedValue => _accelerometer.simulatedValue;

  void setSimulatedValue(double value) =>
      _accelerometer.setSimulatedValue(value);

  Future<void> simulateFall() => _accelerometer.simulateFall();

  Stream<PositionPoint> watchPositions() => _location.positions();

  Future<void> savePosition(PositionPoint position) async {
    await _supabase.requiredClient.from('positions').insert({
      ...position.toMap(),
      'expedition_id': AppConstants.demoExpeditionId,
    });
  }

  Future<void> saveFallEvent(FallEvent event) async {
    await _supabase.requiredClient.from('fall_events').insert({
      ...event.toMap(),
      'expedition_id': AppConstants.demoExpeditionId,
    });
  }

  Future<void> reportFall(FallEvent event) async {
    await saveFallEvent(event);
  }

  Future<void> publishFallAlert() {
    return _chat.sendMessage(
      sender: AppConstants.systemRole,
      text: 'Alerta: posible caída detectada.',
      isSystem: true,
    );
  }

  Future<void> reportSafe() => _chat.sendMessage(
    sender: AppConstants.systemRole,
    text: 'El andinista está bien.',
    isSystem: true,
  );

  Future<void> dispose() => _accelerometer.dispose();
}
