import 'package:latlong2/latlong.dart';

class RoutePreset {
  const RoutePreset({
    required this.name,
    required this.mountain,
    required this.referencePoint,
  });

  final String name;
  final String mountain;
  final LatLng referencePoint;
}

class RoutesPresets {
  const RoutesPresets._();

  static const cotopaxi = RoutePreset(
    name: 'Refugio José Rivas',
    mountain: 'Cotopaxi',
    referencePoint: LatLng(-0.6586, -78.4370),
  );
  static const chimborazo = RoutePreset(
    name: 'Refugio Hermanos Carrel',
    mountain: 'Chimborazo',
    referencePoint: LatLng(-1.4692, -78.8170),
  );
  static const test = RoutePreset(
    name: 'Punto de pruebas',
    mountain: 'Pruebas',
    referencePoint: LatLng(-0.1807, -78.4678),
  );

  static const all = [cotopaxi, chimborazo, test];
}
