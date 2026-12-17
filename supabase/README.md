# Activar la sincronización con el celular

La función ya está en Romodoro, pero apagada. «Sincronizar» aparece en el menú cuando `SYNC` tiene datos en `index.html`. Mientras tanto, la app funciona igual y todo se queda en el navegador.

## Antes de empezar

Habla con sistemas. Necesitas su visto bueno en dos cosas:

1. **Los datos.** Las tareas pueden mencionar clientes u hoteles. Se guardarán en Supabase, y quien administre el proyecto podrá verlas. Pregunta también qué región usar y cuánto tiempo conservarlos.
2. **El correo.** Para enviar códigos hace falta un servidor SMTP. El correo incluido en Supabase solo escribe a miembros del proyecto y tiene un límite de 2 mensajes por hora.

## Pasos

1. **Crea el proyecto** en https://supabase.com con la cuenta que decida la empresa.
2. **Crea la tabla.** Abre `esquema.sql`, cambia `empresa.com` por vuestro dominio y ejecútalo en **SQL Editor**.
3. **Limita el registro.** En **Authentication > Hooks**, activa *Before User Created* con la función `solo_empresa`.
4. **Conecta el correo.** En la configuración de correo de **Authentication**, añade los datos SMTP que te dé sistemas.
5. **Cambia dos plantillas de correo:** *Confirm sign up* y *Magic link or OTP*. Las dos deben mostrar el código, no un enlace:

   ```html
   <h2>Tu código para Romodoro</h2>
   <p>Escríbelo en la app para entrar:</p>
   <p style="font-size:28px;font-weight:bold;letter-spacing:4px">{{ .Token }}</p>
   <p>Si no lo pediste, ignora este correo.</p>
   ```

6. **Pega los datos en `index.html`:** la URL del proyecto y la clave **publicable** (empieza por `sb_publishable_`).

   ```js
   const SYNC={url:'https://TU-PROYECTO.supabase.co',key:'sb_publishable_...'};
   ```

   Esa clave puede estar a la vista. La clave **secreta** (`sb_secret_...`) no debe ponerse nunca aquí: el repositorio es público.

7. **Prueba antes de publicar:** entra en el computador y en el celular con el mismo correo, crea una tarea en uno y mírala en el otro. Comprueba también que una segunda persona no vea tus tareas y que un correo de fuera de la empresa no pueda entrar.

## Límites del plan gratuito (diciembre de 2026)

- El proyecto se pausa tras una semana sin uso, por ejemplo en vacaciones.
- 500 MB de base de datos y 50.000 personas activas al mes.

Revisa las condiciones actuales en https://supabase.com/pricing.

## Cómo funciona

- **Se sincroniza:** tareas, registro, notas, progreso, pausas activas, mascota y ajustes de tiempo.
- **Se queda en cada equipo:** el reloj en marcha, el volumen y el paisaje.
- **Cuándo:** unos segundos después de cada cambio, al volver a la app y cada minuto. Sin conexión, los cambios esperan y se suben después.
- **Si dos equipos cambian lo mismo:** gana el cambio más reciente. Los romodoros de ambos se suman.
- **Borrar la copia de internet:** está en el menú, dentro de «Sincronizar». La cuenta de correo se elimina aparte, en **Authentication > Users**.
