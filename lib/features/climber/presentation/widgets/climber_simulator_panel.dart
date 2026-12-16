import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/clay_surface.dart';
import '../../../../core/widgets/source_badge.dart';

class ClimberSimulatorPanel extends StatelessWidget {
  const ClimberSimulatorPanel({
    required this.simulated,
    required this.acceleration,
    required this.onSourceChanged,
    required this.onReadingChanged,
    required this.onSimulateFall,
    super.key,
  });

  final bool simulated;
  final double acceleration;
  final ValueChanged<bool> onSourceChanged;
  final ValueChanged<double> onReadingChanged;
  final VoidCallback onSimulateFall;

  @override
  Widget build(BuildContext context) {
    return ClaySurface(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Padding(
        padding: EdgeInsets.zero,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Simulador de Defensa',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(
                  width: 42,
                  height: 34,
                  child: FittedBox(
                    child: Switch(
                      value: simulated,
                      onChanged: onSourceChanged,
                      activeThumbColor: const Color(0xFFFF9F1C),
                      activeTrackColor: const Color(0xFFFFE2B5),
                      inactiveThumbColor: const Color(0xFF4D83E8),
                      inactiveTrackColor: AppColors.blue,
                    ),
                  ),
                ),
                SourceBadge(simulated: simulated),
              ],
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Lectura manual: ${acceleration.toStringAsFixed(1)} m/s²',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontSize: 14),
                maxLines: 1,
              ),
            ),
            SizedBox(
              height: 24,
              child: Theme(
                data: Theme.of(context).copyWith(
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 4,
                    overlayShape: SliderComponentShape.noOverlay,
                  ),
                  child: Slider(
                    min: 0,
                    max: 35,
                    divisions: 70,
                    value: acceleration.clamp(0, 35),
                    onChanged: simulated ? onReadingChanged : null,
                    activeColor: const Color(0xFFF4AE4D),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ClayPressable(
                onPressed: onSimulateFall,
                color: const Color(0xFFFF6871),
                radius: 18,
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.notification_important_outlined,
                      color: Colors.white,
                    ),
                    SizedBox(width: 9),
                    Text(
                      'Simular caída',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
