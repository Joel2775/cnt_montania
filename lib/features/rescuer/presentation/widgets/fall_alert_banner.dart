import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/clay_surface.dart';
import '../../domain/rescuer_alert.dart';

class FallAlertBanner extends StatelessWidget {
  const FallAlertBanner({required this.alert, super.key});

  final RescuerAlert alert;

  @override
  Widget build(BuildContext context) {
    final positionText = alert.position == null
        ? 'Última posición no disponible'
        : 'Última posición: ${alert.position!.latitude.toStringAsFixed(5)}, '
              '${alert.position!.longitude.toStringAsFixed(5)}';
    return ClaySurface(
      color: AppColors.danger,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      radius: 24,
      child: Row(
        children: [
          const Icon(Icons.sos, color: Colors.white, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ALERTA DE CAÍDA SIN RESPUESTA',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(positionText, style: const TextStyle(color: Colors.white)),
              ],
            ),
          ),
          const Icon(Icons.check_circle_outline, color: Colors.white),
        ],
      ),
    );
  }
}
