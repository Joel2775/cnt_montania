# Archivo de verificación

| Funcionalidad | Escenario | Cómo lo probé | Resultado | Evidencia |
|---|---|---|---|---|
| Selección de rol | Entrar como andinista | Presioné el botón "Entrar como andinista" desde la pantalla de inicio. | Cumple | evidencias/rol_andinista.png |
| Selección de rol | Entrar como rescatista | Presioné el botón "Entrar como rescatista" desde la pantalla de inicio. | Cumple | evidencias/ rol_rescatista.png|
| Selección de rol | Salir del rol | Presioné el botón "Salir" y comprobé que regresara al inicio y dejara de enviar posiciones. | Cumple |evidencias/salir.png |
| Detección de caídas | Lectura del sensor | Moví el teléfono y comprobé que la lectura del acelerómetro se actualizara y mostrara si era real o simulada. | Cumple |evidencias/ |
| Detección de caídas | Cambio de sensor real a simulado | Activé y desactivé el simulador desde la pantalla del andinista y comprobé el cambio de fuente de datos. | Cumple |evidencias/ |
| Detección de caídas | Variación de aceleración simulada | Moví el control deslizante y comprobé que cambiara la lectura de aceleración. | Cumple |evidencias/caida.png |
| Detección de caídas | Posible caída simulada | Presioné el botón "Simular caída" y comprobé que apareciera la cuenta regresiva de 20 segundos. | Cumple |evidencias/caida.png |
| Detección de caídas | Posible caída real | Generé un movimiento de prueba con el teléfono y comprobé que se detectara una posible caída. | Cumple |evidencias/  |
| Detección de caídas | El andinista está bien | Durante la cuenta regresiva presioné "Estoy bien" y comprobé que no se generara una alerta de emergencia y apareciera el mensaje del sistema en el chat. | Cumple |evidencias/ |
| Detección de caídas | Sin respuesta | Dejé finalizar la cuenta regresiva y comprobé que se guardara el evento con la posición, apareciera el aviso al rescatista y se registrara el mensaje de alerta en el chat. | Cumple |evidencias/ |
| Posición en el mapa | Seguimiento | Concedí el permiso de ubicación y comprobé que la posición se guardara cada 15 segundos y el marcador se actualizara en el mapa del rescatista sin recargar la pantalla. | Cumple |evidencias/ |
| Posición en el mapa | Permiso de ubicación denegado | Denegué el permiso de ubicación y comprobé que apareciera un mensaje explicativo sin que la aplicación se cerrara. | Cumple |evidencias/ |
| Clima | Actualización manual | Presioné el botón "Actualizar" y comprobé que se realizara una nueva consulta del clima. |  Cumple |evidencias/ |
| Clima | Consulta del clima | Abrí la pantalla del rescatista y comprobé que se mostraran la temperatura y el viento según la ubicación del andinista. | Cumple |evidencias/ |
| Clima | Falla de la API | Simulé una falla de conexión o de la API y comprobé que apareciera el mensaje "No se pudo obtener el clima" y el botón "Reintentar". |  Cumple |evidencias/ |
| Chat | Mensaje en tiempo real | Envié un mensaje desde un dispositivo y comprobé que apareciera en el otro dispositivo sin recargar la pantalla. |  Cumple |evidencias/ |
| Chat | Historial de mensajes | Envié varios mensajes, cerré el chat y volví a abrirlo para comprobar que aparecieran ordenados cronológicamente. | Cumple |evidencias/ |
| Chat | Mensajes del sistema | Generé una confirmación de seguridad y una alerta de emergencia y comprobé que los mensajes del sistema se diferenciaran de los mensajes normales. | Cumple |evidencias/ |
| Conexión | Pérdida de conexión | Desactivé Internet y comprobé que la aplicación indicara la desconexión sin cerrarse. |  Cumple |evidencias/ |
| Conexión | Recuperación de conexión | Reactivé Internet y comprobé que se restableciera la comunicación con Supabase. | Cumple |evidencias/ |
| Base de datos | Registro de posiciones | Consulté la tabla de posiciones en Supabase y comprobé que se almacenaran las coordenadas y fechas. |  Cumple |evidencias/ |
| Base de datos | Registro de eventos | Generé una posible emergencia y comprobé que el evento quedara almacenado en Supabase. | Cumple |evidencias/ |
| Base de datos | Registro de mensajes | Envié mensajes desde ambos roles y comprobé que se almacenaran correctamente en Supabase. | Cumple |evidencias/ |