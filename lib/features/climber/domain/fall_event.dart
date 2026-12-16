import 'position_point.dart';

enum FallEventStatus { alert, canceled }

class FallEvent {
  const FallEvent({required this.status, required this.source, this.position});

  final FallEventStatus status;
  final String source;
  final PositionPoint? position;

  Map<String, dynamic> toMap() => {
    'latitude': position?.latitude,
    'longitude': position?.longitude,
    'status': status.name == 'alert' ? 'alerta' : 'cancelada',
    'source': source,
  };
}
