import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

class SourceBadge extends StatelessWidget {
  const SourceBadge({required this.simulated, super.key});

  final bool simulated;

  @override
  Widget build(BuildContext context) {
    final color = simulated ? const Color(0xFFE99C32) : const Color(0xFF3B9C58);
    final background = simulated ? AppColors.peach : AppColors.green;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: .25),
            blurRadius: 9,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            simulated ? Icons.science_outlined : Icons.sensors,
            color: color,
            size: 17,
          ),
          const SizedBox(width: 5),
          Text(
            simulated ? 'SIMULADO' : 'REAL',
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
