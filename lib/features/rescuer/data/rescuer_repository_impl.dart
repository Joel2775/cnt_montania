import '../../../core/supabase/supabase_client.dart';
import '../../../core/constants/app_constants.dart';
import '../../climber/domain/position_point.dart';
import '../domain/rescuer_alert.dart';
import '../domain/weather_info.dart';
import 'weather_datasource.dart';

class RescuerRepositoryImpl {
  const RescuerRepositoryImpl(this._supabase, this._weather);

  final AppSupabaseClient _supabase;
  final WeatherDataSource _weather;

  bool get isConfigured => _supabase.isConfigured;

  Future<PositionPoint?> latestPosition() async {
    final row = await _supabase.requiredClient
        .from('positions')
        .select()
        .eq('expedition_id', AppConstants.demoExpeditionId)
        .order('created_at', ascending: false)
        .limit(1)
        .maybeSingle();
    return row == null ? null : PositionPoint.fromMap(row);
  }

  Stream<PositionPoint?> watchPosition() {
    return _supabase.requiredClient
        .from('positions')
        .stream(primaryKey: ['id'])
        .eq('expedition_id', AppConstants.demoExpeditionId)
        .order('created_at', ascending: false)
        .map((rows) => rows.isEmpty ? null : PositionPoint.fromMap(rows.first));
  }

  Stream<List<RescuerAlert>> watchAlerts() {
    return _supabase.requiredClient
        .from('fall_events')
        .stream(primaryKey: ['id'])
        .eq('expedition_id', AppConstants.demoExpeditionId)
        .order('created_at', ascending: false)
        .map(
          (rows) => rows
              .map((row) => RescuerAlert.fromMap(row))
              .toList(growable: false),
        );
  }

  Future<WeatherInfo> getWeather(PositionPoint position) {
    return _weather.getWeather(
      latitude: position.latitude,
      longitude: position.longitude,
    );
  }
}
