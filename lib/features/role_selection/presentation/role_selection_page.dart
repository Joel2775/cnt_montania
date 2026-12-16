import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/clay_surface.dart';
import '../../climber/data/accelerometer_datasource.dart';
import '../../climber/data/climber_repository_impl.dart';
import '../../climber/data/location_datasource.dart';
import '../../climber/presentation/climber_cubit.dart';
import '../../climber/presentation/climber_page.dart';
import '../../chat/data/chat_repository_impl.dart';
import '../../rescuer/data/rescuer_repository_impl.dart';
import '../../rescuer/presentation/rescuer_page.dart';
import '../domain/user_role.dart';
import 'role_selection_cubit.dart';
import '../../../core/supabase/supabase_client.dart';

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RoleSelectionCubit, UserRole?>(
      builder: (context, role) {
        if (role == UserRole.climber) {
          final supabase = context.read<AppSupabaseClient>();
          final chat = context.read<ChatRepositoryImpl>();
          final repository = ClimberRepositoryImpl(
            AccelerometerDataSource(),
            LocationDataSource(),
            supabase,
            chat,
          );
          return BlocProvider(
            create: (_) => ClimberCubit(repository)..start(),
            child: ClimberPage(
              onExit: context.read<RoleSelectionCubit>().exitRole,
            ),
          );
        }

        if (role == UserRole.rescuer) {
          return RescuerPage(
            repository: context.read<RescuerRepositoryImpl>(),
            onExit: context.read<RoleSelectionCubit>().exitRole,
          );
        }

        return Scaffold(
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxHeight < 700;
                final cardHeight = compact ? 132.0 : 168.0;
                final titleSize = compact ? 42.0 : 50.0;
                final subtitleSize = compact ? 20.0 : 26.0;

                return Padding(
                  padding: EdgeInsets.fromLTRB(
                    compact ? 14 : 18,
                    compact ? 14 : 34,
                    compact ? 14 : 18,
                    compact ? 8 : 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ClaySurface(
                        color: AppColors.surface,
                        radius: 22,
                        padding: EdgeInsets.symmetric(
                          horizontal: compact ? 12 : 20,
                          vertical: compact ? 10 : 14,
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.satellite_alt,
                              color: AppColors.secondaryText,
                            ),
                            SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                'Enlace Satelital Starlink · Cotopaxi / Chimborazo',
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: AppColors.text,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: compact ? 24 : 42),
                      Text(
                        'Andes Rescue',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.displaySmall
                            ?.copyWith(
                              fontWeight: FontWeight.w900,
                              letterSpacing: -.8,
                              fontSize: titleSize,
                            ),
                      ),
                      SizedBox(height: compact ? 4 : 8),
                      Text(
                        'Selecciona tu rol operativo en la expedición',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.secondaryText,
                          fontSize: subtitleSize,
                          height: 1.25,
                        ),
                      ),
                      SizedBox(height: compact ? 18 : 30),
                      SizedBox(
                        height: cardHeight,
                        child: ClayPressable(
                          color: AppColors.blue,
                          radius: 32,
                          padding: EdgeInsets.symmetric(
                            horizontal: compact ? 18 : 24,
                            vertical: 18,
                          ),
                          onPressed: () => context
                              .read<RoleSelectionCubit>()
                              .selectRole(UserRole.climber),
                          child: const _RoleOption(
                            icon: Icons.landscape,
                            color: Color(0xFF4D83E8),
                            title: 'Entrar como andinista',
                            compact: true,
                          ),
                        ),
                      ),
                      SizedBox(height: compact ? 12 : 18),
                      SizedBox(
                        height: cardHeight,
                        child: ClayPressable(
                          color: AppColors.teal,
                          radius: 32,
                          padding: EdgeInsets.symmetric(
                            horizontal: compact ? 18 : 24,
                            vertical: 18,
                          ),
                          onPressed: () => context
                              .read<RoleSelectionCubit>()
                              .selectRole(UserRole.rescuer),
                          child: const _RoleOption(
                            icon: Icons.health_and_safety,
                            color: Color(0xFF20B9A8),
                            title: 'Entrar como rescatista',
                            compact: true,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Center(
                        child: ClaySurface(
                          color: AppColors.surface,
                          radius: 18,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.terrain,
                                color: AppColors.secondaryText,
                              ),
                              SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'CNT & Starlink',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Cobertura de Emergencia',
                                    style: TextStyle(
                                      color: AppColors.secondaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _RoleOption extends StatelessWidget {
  const _RoleOption({
    required this.icon,
    required this.color,
    required this.title,
    required this.compact,
  });

  final IconData icon;
  final Color color;
  final String title;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: compact ? 88 : 112,
          height: compact ? 88 : 112,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: .35),
                blurRadius: 14,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: Icon(icon, size: compact ? 46 : 58, color: Colors.white),
        ),
        SizedBox(width: compact ? 18 : 24),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  fontSize: compact ? 29 : 34,
                  height: 1.08,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
