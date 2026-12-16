class AppConstants {
  const AppConstants._();

  static const climberRole = 'andinista';
  static const rescuerRole = 'rescatista';
  static const systemRole = 'sistema';
  static const climberName = 'Andinista';
  static const rescuerName = 'Rescatista';
  static const demoExpeditionId = 'cotopaxi-chimborazo-demo';

  static const locationUpdateInterval = Duration(seconds: 15);
  static const fallCountdownSeconds = 20;
  static const freeFallThresholdMetersPerSecondSquared = 3.0;
  static const impactThresholdMetersPerSecondSquared = 24.0;
  static const fallImpactWindow = Duration(milliseconds: 1500);
  static const gravityMetersPerSecondSquared = 9.8;
}
