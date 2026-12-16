## contexto
La CNT  empezo a vender palanes moviles con conexion satelitas Starlink, y con ellos hay datos en los refugios y rutas de ascenso del Cotopaxi y del Chimborazo. Una agrupacion de guias quiere una aplicacion para dos personas: el andinista que sube y el rescatista de guardia en el refugio.

El andinista comparte su posicion. El rescatista la ve en un mapa, consulta el cilima en ese punto y conversa con el andinista por chat. Si el telefono del andinista detecta una posible caida, se avisa al rescatista, pero antes el andinista tiene unos segundos para indicar que esta bien, porque un telefono que se cae de la mochila tambien puede parecer caida.


## lo que debe sensar la aplicacion
la aplicacion usa el acelerometro del telefono del andinista para reconocer una caida. Una caida se ve asi, durante un instante el telefono casi no registra aceleracion, porque va en el aire, y enseguida recibe un golpe fuerte. Para eso debe leer la aceleracion que incluye la gravedad; con el telefono quieto sobre la mesa la lectura ronda 9.8m/s**2

Simulador obligatorio: la aplicacion debe incluir un simulador para validar el dia de la defensa: un interruptor visible para pasar del sensor real al modo simulado, un control deslizante para variar la lectura y un boton "Simular caida" que produzca el evento completo. en pantalla siempre debe verse si la lectura  es real o simulada. la pantalla no debe cambiar segun la fuente: el cambio entre sensor real y simulado se ahcer afuera de ella.



## Tecnologias

- flutter
- Supabase como base de datos y para el chat en tiempo rela (Realtime). No se usa Supabase Auth: los dos roles estan definidos en la aplicacion. No es necesaria una gestion completa de suaurios, trabajar ya con datos quemados
- Un mapa sin costo de uso. Como referencia, flutter_map con OpenStreetMap; puede usar otro siempre que no requiera activar facturacion.
- una api de clima con tier gratuita. como referencia, Open-Meteo y WeatherAPI.com.Puede usar otrs API de clima gratuita 
- una arquitectura de softwre que separa responsabilidades: por lo que se propone arquitectura clean con slicing vertical


## Base de datos
en la base de datos se necesita guardar al menos los mensajes del chat, las posiciones enviadas y los eventos detectados.

# Requisitos

## Seleccion de rol
### Excenario 1: Entrar con un rol
Dado que la aplicacion muestra la pantalla de incio con los botones  "Entrar como andinista" y "Entrar como rescatista"
Cuando el usuario presiona uno de los dos botones 
Entonces se abre la pantalla de ese rol

### Escenario 2: Salir del rol
Dado que el usuario esta en la pantalla de suu rol
Cuando presiona Salir 
Entonces devuelve a la pantalla de incio y la aplicacion deja de enviar posiciones

## Deteccion de caidas
### Excenario 1: Lectura del sensor
Dado que el andinista tiene abierta su mochila
Cuando el telefono se mueve 
Entonces se ve la lectura del acelerometro actualizandose y la indicacion de si es real o simulada

### Excenario 2: Posible caida
Dado que el andinista tiene abierta su pantalla
Cuando se detecta una caida, con el sensor real o con el boron "Simular caida"
Entonces aparace una cuenta regresiva de 20 segundos con un bototn "Estoy bien"

### Excenario 3: El andinista esta bien
Dado que la cuenta regresiva esta en curso
Cuando el andinista presiona "Estoy bien"
Entoncesno se avisa al rescatista y en el chat aparece un mensaje del sistema que dice que el andinista esta bien.

### Excenario 4: Sin respuesta 
Dado que la cuenta regresiva esta en curso
Cuando llega a cero
Entonces se guarda el evento con la posicion, el rescatista ve un aviso en su pantalla y el chat aparece un mensaje del sistema con la alerta

## Posicion en el mapa
### Excenario 1: Seguimiento
Dado que el andinista concedio el permiso de ubicacion
Cuando pasan 15 segundos
Entonces su posicion se guarda y el marcador se mueve en el mapa del rescatista sin recargar la pantalla

### Excenario 2:permiso negado
Dado que el andinista abre su pantalla
Cuando niega el permiso de ubicacion
Entonces se muestra un mensaje que explica para que se necesita y la aplicacion no se cierra

## Clima en la posicion del andinista
### Excenario 1: Consulata el clima 
Dado que existe una posicion del andinista 
Cuando el rescatista abre su pantalla o presiona Actualizar
Entonces se muestra la temperatura y el viento en esa posicion

### Excenario 2: Falla de la API
Dado que la consulta del clima falla 
Cuandoel rescatista mira la tarjeta del clima
Entonces se muestra "No se púdo obtener el clima" con un boton Reintentar y la aplicacion no se cierra.

### Chat
### Excenario 1: Mensaje entimepo real
Dado que los dos roles tiene el chat abierto en dispositivos distintos 
Cuando uno envia un mensaje 
Entonces el otro lo ve aparecer sin recargar

### Excenario 2: Historial y mensajes del sistema 
Dado que existen mensajes guardados
Cuando el suuario abre el chat
Entonces ve los mensajes anteriores en orden, y los maensajes del sistema se distinguen de lso escritos por las personas.

