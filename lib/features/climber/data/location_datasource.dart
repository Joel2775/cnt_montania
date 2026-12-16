import 'package:geolocator/geolocator.dart';

import '../../../core/constants/app_constants.dart';
import '../domain/position_point.dart';

class LocationPermissionException implements Exception {
  const LocationPermissionException(this.message);

  final String message;

  @override
  String toString() => message;
}

class LocationDataSource {
  Future<void> ensurePermission() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationPermissionException(
        'Activa el GPS para compartir tu ubicación.',
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw const LocationPermissionException(
        'Se necesita el permiso de ubicación para compartir tu posición con el rescatista.',
      );
    }
  }

  Stream<PositionPoint> positions() async* {
    await ensurePermission();
    while (true) {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      yield PositionPoint(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracy: position.accuracy,
        recordedAt: position.timestamp,
      );
      await Future<void>.delayed(AppConstants.locationUpdateInterval);
    }
  }
}
