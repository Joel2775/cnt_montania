import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/supabase/supabase_client.dart';
import '../../../core/widgets/clay_surface.dart';
import '../../chat/presentation/chat_panel.dart';
import '../data/rescuer_repository_impl.dart';
import 'rescuer_cubit.dart';
import 'widgets/fall_alert_banner.dart';
import 'widgets/rescuer_map_widget.dart';
import 'widgets/weather_card_widget.dart';

class RescuerPage extends StatelessWidget {
  const RescuerPage({
    required this.repository,
    required this.onExit,
    super.key,
  });

  final RescuerRepositoryImpl repository;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RescuerCubit(repository)..start(),
      child: _RescuerView(onExit: onExit),
    );
  }
}

class _RescuerView extends StatelessWidget {
  const _RescuerView({required this.onExit});

  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    final configured = context.read<AppSupabaseClient>().isConfigured;

    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<RescuerCubit, RescuerState>(
          builder: (context, state) {
            final cubit = context.read<RescuerCubit>();
            final mapSection = Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: RescuerMapWidget(position: state.position),
                  ),
                ),
                SizedBox(
                  height: 82,
                  child: WeatherCardWidget(
                    weather: state.weather,
                    loading: state.weatherLoading,
                    error: state.weatherError,
                    hasPosition: state.position != null,
                    onRefresh: cubit.refreshWeather,
                  ),
                ),
              ],
            );

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 42, 16, 12),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Refugio · Rescatista',
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      ClayPressable(
                        onPressed: onExit,
                        color: AppColors.pink,
                        radius: 18,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.logout, color: AppColors.danger),
                            SizedBox(width: 6),
                            Text(
                              'Salir',
                              style: TextStyle(
                                color: AppColors.danger,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (state.latestAlert != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: FallAlertBanner(alert: state.latestAlert!),
                  ),
                if (state.positionError != null)
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      state.positionError!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      if (constraints.maxWidth < 700) {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
                          child: Column(
                            children: [
                              Expanded(
                                flex: 52,
                                child: ClaySurface(
                                  color: AppColors.surface,
                                  radius: 26,
                                  padding: const EdgeInsets.all(10),
                                  child: mapSection,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Expanded(
                                flex: 48,
                                child: ClaySurface(
                                  color: AppColors.surface,
                                  radius: 26,
                                  child: const ChatPanel(
                                    sender: AppConstants.rescuerRole,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: ClaySurface(
                                color: AppColors.surface,
                                radius: 26,
                                padding: const EdgeInsets.all(10),
                                child: mapSection,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: ClaySurface(
                                color: AppColors.surface,
                                radius: 26,
                                child: const ChatPanel(
                                  sender: AppConstants.rescuerRole,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                if (!configured)
                  const Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      'Conecta Supabase para recibir posiciones y chat.',
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
