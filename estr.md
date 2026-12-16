lib/
├── main.dart
├── app/
│   └── app.dart
├── core/
│   ├── constants/
│   │   ├── app_constants.dart        # Roles quemados ('andinista', 'rescatista'), ruta/expedición y umbrales (~9.8 m/s², caída libre e impacto)
│   │   └── routes_presets.dart       # Coordenadas base de referencia (Cotopaxi / Chimborazo / pruebas)
│   ├── supabase/
│   │   └── supabase_client.dart      # Inicialización del cliente Supabase (sin Auth)
│   └── widgets/
│       └── source_badge.dart         # Indicador visible REAL / SIMULADO
└── features/
    ├── role_selection/
    │   ├── domain/
    │   │   └── user_role.dart
    │   └── presentation/
    │       └── role_selection_page.dart
    ├── climber/
    │   ├── domain/
    │   │   ├── position_point.dart
    │   │   ├── fall_event.dart
    │   │   └── fall_thresholds.dart
    │   ├── data/
    │   │   ├── accelerometer_datasource.dart   # Lectura de acelerómetro con gravedad + generador de señal simulada
    │   │   ├── location_datasource.dart        # Permisos y captura GPS cada 15 s
    │   │   └── climber_repository_impl.dart
    │   └── presentation/
    │       ├── climber_page.dart             # Vista principal del andinista + simulador integrado + cuenta regresiva de 20 s
    │       └── widgets/
    │           ├── fall_countdown_overlay.dart
    │           └── climber_simulator_panel.dart
    ├── rescuer/
    │   ├── domain/
    │   │   ├── weather_info.dart
    │   │   └── rescuer_alert.dart
    │   ├── data/
    │   │   ├── weather_datasource.dart       # Consulta a API gratuita (Open-Meteo / WeatherAPI)
    │   │   └── rescuer_repository_impl.dart
    │   └── presentation/
    │       ├── rescuer_page.dart             # Mapa en vivo (flutter_map + OSM), tarjeta de clima y aviso de caída sin respuesta
    │       └── widgets/
    │           ├── rescuer_map_widget.dart
    │           ├── weather_card_widget.dart
    │           └── fall_alert_banner.dart
    └── chat/
        ├── domain/
        │   └── chat_message.dart             # Distingue mensajes de usuario vs. mensajes del sistema
        ├── data/
        │   └── chat_repository_impl.dart     # Historial ordenado + suscripción Supabase Realtime
        └── presentation/
            └── chat_panel.dart