class PositionPoint {
  const PositionPoint({
    required this.latitude,
    required this.longitude,
    this.accuracy,
    this.recordedAt,
  });

  final double latitude;
  final double longitude;
  final double? accuracy;
  final DateTime? recordedAt;

  factory PositionPoint.fromMap(Map<String, dynamic> map) {
    return PositionPoint(
      latitude: (map['latitude'] as num).toDouble(),
      longitude: (map['longitude'] as num).toDouble(),
      accuracy: (map['accuracy'] as num?)?.toDouble(),
      recordedAt: map['created_at'] == null
          ? null
          : DateTime.parse(map['created_at'] as String),
    );
  }

  Map<String, dynamic> toMap() => {
    'latitude': latitude,
    'longitude': longitude,
    'accuracy': accuracy,
  };
}
