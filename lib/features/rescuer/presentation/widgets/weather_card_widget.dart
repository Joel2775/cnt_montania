import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/clay_surface.dart';
import '../../domain/weather_info.dart';

class WeatherCardWidget extends StatelessWidget {
  const WeatherCardWidget({
    required this.weather,
    required this.loading,
    required this.error,
    required this.hasPosition,
    required this.onRefresh,
    super.key,
  });

  final WeatherInfo? weather;
  final bool loading;
  final String? error;
  final bool hasPosition;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return ClaySurface(
      color: AppColors.teal,
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(14),
      radius: 24,
      child: Padding(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Clima en la posición del andinista',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                ClayPressable(
                  onPressed: hasPosition && !loading ? onRefresh : null,
                  color: AppColors.surface,
                  radius: 18,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.refresh, color: Color(0xFF3A9B88)),
                      const SizedBox(width: 6),
                      Text(
                        error == null ? 'Actualizar' : 'Reintentar',
                        style: const TextStyle(
                          color: Color(0xFF3A9B88),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (loading)
              const LinearProgressIndicator()
            else if (error != null)
              const Text(
                'No se pudo obtener el clima',
                style: TextStyle(color: AppColors.secondaryText),
              )
            else if (weather != null)
              Text(
                '${weather!.temperatureCelsius.toStringAsFixed(1)} °C  ·  '
                'Viento ${weather!.windSpeedKmh.toStringAsFixed(1)} km/h',
              )
            else
              const Text('Sin posición disponible'),
          ],
        ),
      ),
    );
  }
}
