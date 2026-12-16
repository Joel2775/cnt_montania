import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/source_badge.dart';
import '../../../core/widgets/clay_surface.dart';
import '../../chat/presentation/chat_panel.dart';
import 'climber_cubit.dart';
import 'widgets/climber_simulator_panel.dart';
import 'widgets/fall_countdown_overlay.dart';

class ClimberPage extends StatelessWidget {
  const ClimberPage({required this.onExit, super.key});

  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ClimberCubit, ClimberState>(
        builder: (context, state) {
          final cubit = context.read<ClimberCubit>();
          return SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxHeight < 780;
                final horizontal = compact ? 12.0 : 18.0;

                return Stack(
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        horizontal,
                        compact ? 14 : 24,
                        horizontal,
                        compact ? 8 : 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(
                            height: compact ? 42 : 58,
                            child: Row(
                              children: [
                                SourceBadge(simulated: state.simulated),
                                const Expanded(
                                  child: Text(
                                    'Ruta Cotopaxi · Starlink CNT',
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppColors.secondaryText,
                                    ),
                                  ),
                                ),
                                ClayPressable(
                                  onPressed: onExit,
                                  color: AppColors.pink,
                                  radius: 18,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),
                                  child: const Text(
                                    'Salir',
                                    style: TextStyle(
                                      color: AppColors.danger,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: compact ? 8 : 14),
                          Expanded(
                            flex: compact ? 24 : 28,
                            child: ClaySurface(
                              color: AppColors.blue,
                              padding: EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: compact ? 10 : 16,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Acelerómetro (con gravedad)',
                                    style: TextStyle(
                                      color: AppColors.secondaryText,
                                      fontSize: compact ? 14 : 17,
                                    ),
                                  ),
                                  SizedBox(height: compact ? 2 : 8),
                                  FittedBox(
                                    child: Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(
                                            text: state.acceleration
                                                .toStringAsFixed(2),
                                            style: TextStyle(
                                              fontSize: compact ? 54 : 68,
                                              height: 1.1,
                                              fontWeight: FontWeight.w900,
                                              color: AppColors.text,
                                            ),
                                          ),
                                          TextSpan(
                                            text: ' m/s²',
                                            style: TextStyle(
                                              fontSize: compact ? 22 : 26,
                                              fontWeight: FontWeight.w800,
                                              color: AppColors.text,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: compact ? 4 : 8),
                                  const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.circle,
                                        color: Color(0xFF53B978),
                                        size: 12,
                                      ),
                                      SizedBox(width: 7),
                                      Flexible(
                                        child: Text(
                                          'Teléfono en seguimiento · GPS cada 15s',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: AppColors.secondaryText,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: compact ? 8 : 12),
                          Expanded(
                            flex: compact ? 24 : 27,
                            child: ClimberSimulatorPanel(
                              simulated: state.simulated,
                              acceleration: state.acceleration,
                              onSourceChanged: cubit.setSimulated,
                              onReadingChanged: cubit.setSimulatedReading,
                              onSimulateFall: cubit.simulateFall,
                            ),
                          ),
                          if (state.locationMessage != null)
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: compact ? 2 : 4,
                              ),
                              child: Text(
                                state.locationMessage!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: compact ? 11 : 12,
                                  color: AppColors.secondaryText,
                                ),
                              ),
                            ),
                          SizedBox(height: compact ? 4 : 8),
                          Expanded(
                            flex: compact ? 34 : 38,
                            child: ClaySurface(
                              color: AppColors.surface,
                              radius: 26,
                              child: const ChatPanel(
                                sender: AppConstants.climberRole,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (state.fallStatus == ClimberFallStatus.countdown)
                      Positioned.fill(
                        child: ColoredBox(
                          color: AppColors.text.withValues(alpha: .24),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 340),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: FallCountdownOverlay(
                                  secondsRemaining: state.secondsRemaining,
                                  onConfirmSafe: cubit.confirmSafe,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
