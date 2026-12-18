# Romodoro

Temporizador de enfoque estilo pomodoro (roiback + pomodoro) con tareas, notas tipo post-it, sonidos ambiente lo-fi, paisajes de fondo, una mascota que vive en la sala de relajación, pausas activas con ejercicios guiados y una sala de relajación con juegos (bloques, puzzle, memoria) y actividades tranquilas (respiración guiada, plástico de burbujas, piano de lluvia).

Es un sitio estático: un solo `index.html` sin dependencias ni paso de compilación. Todo lo que guarda cada persona (tareas, notas, progreso, mascota, ajustes) vive en `localStorage` de su navegador, salvo que se active la sincronización.

## Estructura

```
index.html              La app completa (HTML, CSS y JS)
dias.js                 Curiosidades y frases: una por cada día del año y otras sin fecha
bg/                     Fotos de fondo (Unsplash) y navidad.svg, ilustración propia
icon.svg, icon-*.png    Iconos de la app
apple-touch-icon.png    Icono para iPhone / iPad
manifest.webmanifest    Permite instalarla como app (PWA)
og.jpg                  Imagen al compartir el enlace
vercel.json             Caché y cabeceras para Vercel
bocetos/                Bocetos de diseño (no se publican, ver .vercelignore)
supabase/               Guía y tabla para activar la sincronización (no se publica)
```

## Espacios

La app muestra un solo espacio a la vez. Se cambia con el menú superior (inferior en el móvil).

- **Enfoque:** el reloj, con pestañas para Romodoro, Descanso corto y Descanso largo, y una tarjeta con Tareas o Notas. Al pulsar «Empezar» entra el modo enfoque: solo quedan el reloj, la tarea actual y «Pausar».
- **Pausa activa:** en grande, la pausa que toca; debajo, la otra, la semana y los ejercicios sueltos.
- **Relajación:** seis actividades y la cuenta atrás del descanso. Abrir una actividad inicia el descanso. Si interrumpes un enfoque para descansar, al volver lo retomas donde iba.

Al terminar un enfoque aparece una pantalla para elegir: descansar, seguir enfocándote o, si es la hora, hacer la pausa activa. Progreso, mascota, paisaje, ajustes y atajos están en el botón de menú.

La mascota (gatito o perrito) pasea por la sala de relajación y de vez en cuando juega sola con su pelota; mientras corre el enfoque, no juega. En el menú se elige su color, un accesorio (lazo, collar con cascabel o gorro navideño), su pelota (tenis, lana, playa o fútbol) y su nombre.

Los espacios se definen en `SPACES` y `VIEW`, y se cambian con `showSp()`.

## Paisajes y temporizador flotante

- **Paisaje:** se elige en el menú. «Navidad» trae nieve, que se puede apagar, y se mantiene en todos los espacios y con cualquier sonido. Se activa sola una vez por temporada, del 1 de diciembre al 6 de enero, y al terminar vuelve el paisaje anterior. Si la persona elige otro, se respeta. Las fechas están en `season()`.
- **Temporizador flotante:** una ventana pequeña que queda encima de las demás. Usa Document Picture-in-Picture, disponible en Chrome y Edge de escritorio; en los demás navegadores de escritorio el botón está y, al pulsarlo, explica que hay que abrir Romodoro en Chrome o Edge. En teléfonos no aparece.

## Aviso al terminar

Cuando acaba un enfoque o un descanso suena una alarma de campanas (tres rondas), la pantalla tiembla y, en celulares Android, el teléfono vibra. iPhone y los computadores no dejan vibrar desde una web. La alarma se programa al arrancar el reloj, así suena a su hora aunque Romodoro esté detrás de otras ventanas. Si la pestaña está escondida, el título parpadea y, con las notificaciones activadas, aparece un aviso del sistema. Todo se ajusta en «Ajustes de tiempo». Tras recargar la página con el reloj en marcha, el navegador no deja sonar nada hasta tocar la página una vez.

## Tipografías

Karla para títulos y números, Inconsolata para el texto y Caveat solo en los post-it. Se cargan de Google Fonts.

## Curiosidades y frases

En Enfoque aparece qué pasó un día como hoy, con una frase que sale de esa historia. Al terminar cada enfoque, o con el botón de recargar, pasa a una curiosidad sin fecha. Se ocultan mientras te enfocas. Para cambiarlas, edita `dias.js`: `DIAS` usa la clave mes y día (`"1217"`) y `DATOS` no lleva fecha.

## Registro y sincronización

- **Tareas:** cada una puede llevar estado (para después, por hacer, en curso, hecha, cancelada), prioridad y fecha. Todo es opcional: con escribir el nombre basta. Primero salen las vencidas y las de hoy, luego las demás por prioridad y fecha. Al empezar un enfoque, la tarea elegida pasa a «En curso». Los filtros y la búsqueda no se guardan al cerrar. El panel de tareas y notas se puede ocultar con el botón de su esquina y volver a mostrar junto a «Empezar»; cada dispositivo lo recuerda.
- **Registro:** está en «Progreso y registro». Guarda por día las tareas terminadas y los romodoros de cada una. Al día siguiente, las terminadas salen de la lista. Quitar de la lista una tarea ya trabajada no la borra del registro.
- **Sincronización con el celular:** es opcional y viene apagada. Para activarla, sigue [supabase/README.md](supabase/README.md).

## Pausa activa

Dos rutinas guiadas de unos 6 minutos, de lunes a viernes a las 9:00 a. m. y a las 3:00 p. m. (hora del equipo de cada persona), más 13 ejercicios sueltos. Un personaje dibujado en SVG hace cada movimiento al ritmo de la guía.

- El aviso aparece durante la hora siguiente a cada horario y solo si Romodoro está abierto. Las notificaciones del navegador son opcionales.
- Al empezar, el temporizador se detiene; al salir, continúa donde estaba.
- Cada pausa se marca como hecha al terminar la guía o a mano, con la casilla «Ya la hice». Se reinicia cada día.
- Al terminar, el coach felicita a la persona y le muestra sus pausas de la semana y su racha. Los mensajes están en `CHEERS`.
- Para cambiar horarios o rutinas, edita `SLOTS` en `index.html`. Para cambiar ejercicios, tiempos o textos, edita `EX`.

## Probar en local

```bash
npm run dev
```

Abre la dirección que aparece (normalmente http://localhost:3000).

## Publicar en Vercel

### Opción A: desde la terminal (la más rápida)

```bash
cd romodoro
npx vercel --prod
```

La primera vez te pedirá iniciar sesión en Vercel en el navegador y confirmar el nombre del proyecto. Acepta los valores por defecto: no hay comando de build y la carpeta de salida es la raíz. Al terminar te da la URL pública.

También puedes usar `npm run deploy`, que hace lo mismo.

### Opción B: con GitHub

1. Crea un repositorio nuevo en GitHub y sube esta carpeta:
   ```bash
   git init && git add . && git commit -m "Romodoro"
   git branch -M main
   git remote add origin https://github.com/TU-USUARIO/romodoro.git
   git push -u origin main
   ```
2. En https://vercel.com/new importa ese repositorio.
3. En "Framework Preset" elige **Other**, deja vacíos el comando de build y el directorio de salida, y pulsa **Deploy**.

Cada vez que subas cambios a `main`, Vercel publicará la nueva versión sola.

## Créditos de las fotos

Fotos de [Unsplash](https://unsplash.com), bajo la Licencia Unsplash:

- Lago con montañas: Roberto Nickson
- Playa al atardecer: Sean Oulashin
- Bosque con niebla: Philipp
- Colinas junto al lago: Devi Raj M
- Cabaña nevada: Sean C Davis
- Laguna tropical: Bernd Dittrich
