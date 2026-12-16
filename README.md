# CNT Montaña Segura

Aplicación Flutter para seguimiento del andinista, alertas de caída, clima y chat con el rescatista.

## Configuración

1. Completa `.env` con `SUPABASE_URL` y `SUPABASE_PUBLISHABLE_KEY` (también se acepta `SUPABASE_ANON_KEY` por compatibilidad). No se utiliza Supabase Auth; los roles son `andinista` y `rescatista`.
2. Ejecuta el esquema de `docs/supabase.sql` en el editor SQL de Supabase. Configura Realtime para `positions`, `chat_messages` y `fall_events`.
3. La consulta meteorológica usa Open-Meteo y OpenStreetMap no requiere una clave de API.
4. Ejecuta `flutter pub get` y `flutter run`.

## Estructura

- `lib/app`: configuración e inyección de dependencias.
- `lib/core`: constantes, cliente Supabase y widgets compartidos.
- `lib/features`: selección de rol, andinista, rescatista y chat; cada flujo separa dominio, datos y presentación.
- Los Cubit de presentación administran el estado; los repositorios conectan las fuentes de datos con cada funcionalidad.
- Los datos se limitan a la expedición demo `cotopaxi-chimborazo-demo`; el esquema SQL permite acceso anónimo para este prototipo y no debe reutilizarse como configuración de producción.

El simulador permite variar la lectura y produce una secuencia de caída libre e impacto. La ubicación se solicita al entrar como andinista y se comparte cada 15 segundos mientras el rol está activo.
