import 'dart:async';
import 'dart:math';

import 'package:sensors_plus/sensors_plus.dart';

import '../../../core/constants/app_constants.dart';

class AccelerometerDataSource {
  final StreamController<double> _simulatedReadings =
      StreamController<double>.broadcast();
  double _simulatedValue = AppConstants.gravityMetersPerSecondSquared;

  Stream<double> get realReadings => accelerometerEventStream().map(
    (event) => sqrt(event.x * event.x + event.y * event.y + event.z * event.z),
  );

  Stream<double> get simulatedReadings => _simulatedReadings.stream;

  double get simulatedValue => _simulatedValue;

  void setSimulatedValue(double value) {
    _simulatedValue = value;
    _simulatedReadings.add(value);
  }

  Future<void> simulateFall() async {
    setSimulatedValue(0);
    await Future<void>.delayed(const Duration(milliseconds: 400));
    setSimulatedValue(28);
  }

  Future<void> dispose() => _simulatedReadings.close();
}
