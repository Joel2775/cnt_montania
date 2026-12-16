import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/clay_surface.dart';

class FallCountdownOverlay extends StatelessWidget {
  const FallCountdownOverlay({
    required this.secondsRemaining,
    required this.onConfirmSafe,
    super.key,
  });

  final int secondsRemaining;
  final VoidCallback onConfirmSafe;

  @override
  Widget build(BuildContext context) {
    return ClaySurface(
      color: AppColors.pink,
      padding: const EdgeInsets.all(14),
      child: Padding(
        padding: EdgeInsets.zero,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Posible caída · $secondsRemaining segundos',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppColors.text,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ClayPressable(
                onPressed: onConfirmSafe,
                color: AppColors.green,
                radius: 18,
                padding: const EdgeInsets.symmetric(vertical: 13),
                child: const Text(
                  'Estoy bien',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.text,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
