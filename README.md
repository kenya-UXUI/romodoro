# Romodoro

Temporizador de enfoque estilo pomodoro (roiback + pomodoro) con tareas, notas tipo post-it, sonidos ambiente lo-fi, paisajes de fondo, una mascota que pasea por la interfaz y una sala de pausa con juegos (bloques, puzzle, memoria) y relajación (respiración guiada, plástico de burbujas, piano de lluvia).

Es un sitio estático: un solo `index.html` sin dependencias ni paso de compilación. Todo lo que guarda cada persona (tareas, notas, progreso, mascota, ajustes) vive en `localStorage` de su navegador.

## Estructura

```
index.html              La app completa (HTML, CSS y JS)
bg/                     Fotos de fondo (Unsplash)
icon.svg, icon-*.png    Iconos de la app
apple-touch-icon.png    Icono para iPhone / iPad
manifest.webmanifest    Permite instalarla como app (PWA)
og.jpg                  Imagen al compartir el enlace
vercel.json             Caché y cabeceras para Vercel
```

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
