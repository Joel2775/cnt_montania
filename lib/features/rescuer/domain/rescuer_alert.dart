import '../../climber/domain/position_point.dart';

class RescuerAlert {
  const RescuerAlert({
    required this.status,
    required this.source,
    required this.createdAt,
    this.position,
  });

  final String status;
  final String source;
  final DateTime createdAt;
  final PositionPoint? position;

  factory RescuerAlert.fromMap(Map<String, dynamic> map) {
    final hasPosition = map['latitude'] != null && map['longitude'] != null;
    return RescuerAlert(
      status: map['status'] as String,
      source: map['source'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
      position: hasPosition ? PositionPoint.fromMap(map) : null,
    );
  }
}
