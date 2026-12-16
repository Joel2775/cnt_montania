import '../../../core/constants/app_constants.dart';

class FallThresholds {
  const FallThresholds._();

  static const freeFall = AppConstants.freeFallThresholdMetersPerSecondSquared;
  static const impact = AppConstants.impactThresholdMetersPerSecondSquared;
  static const impactWindow = AppConstants.fallImpactWindow;
}
