import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/constants/app_colors.dart';
import '../core/supabase/supabase_client.dart';
import '../features/chat/data/chat_repository_impl.dart';
import '../features/rescuer/data/rescuer_repository_impl.dart';
import '../features/rescuer/data/weather_datasource.dart';
import '../features/role_selection/presentation/role_selection_cubit.dart';
import '../features/role_selection/presentation/role_selection_page.dart';

class CntApp extends StatelessWidget {
  const CntApp({required this.supabase, super.key});

  final AppSupabaseClient supabase;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: supabase),
        RepositoryProvider(
          create: (context) =>
              ChatRepositoryImpl(context.read<AppSupabaseClient>()),
        ),
        RepositoryProvider(
          create: (context) => RescuerRepositoryImpl(
            context.read<AppSupabaseClient>(),
            const WeatherDataSource(),
          ),
        ),
      ],
      child: BlocProvider(
        create: (_) => RoleSelectionCubit(),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'CNT Montaña Segura',
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF25B9AD),
              brightness: Brightness.light,
            ).copyWith(surface: AppColors.surface, error: AppColors.danger),
            scaffoldBackgroundColor: AppColors.background,
            textTheme: ThemeData.light().textTheme.apply(
              bodyColor: AppColors.text,
              displayColor: AppColors.text,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.background,
              foregroundColor: AppColors.text,
              elevation: 0,
              centerTitle: false,
            ),
            cardTheme: CardThemeData(
              color: AppColors.surface,
              elevation: 5,
              shadowColor: const Color(0x332D4770),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
                side: BorderSide(color: Colors.white.withValues(alpha: .9)),
              ),
            ),
            filledButtonTheme: FilledButtonThemeData(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFFF6871),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 15,
                ),
                elevation: 5,
                shadowColor: const Color(0x55FF6871),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.text,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                textStyle: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: AppColors.background,
              hintStyle: const TextStyle(color: AppColors.secondaryText),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          home: const RoleSelectionPage(),
        ),
      ),
    );
  }
}
