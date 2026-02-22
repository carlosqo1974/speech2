# Speech Analytics para Contact Center

Aplicación web moderna para gestionar campañas de evaluación de llamadas, transcripción con ElevenLabs y análisis de parámetros con OpenAI.

## Funcionalidades
- Autenticación con roles (`admin` y `monitor`).
- Gestión de campañas con prompt general.
- Parámetros por campaña con resultados:
  - `discreto`: `Cumple` / `No Cumple`.
  - `libre`: texto libre definido por prompt.
- Carga de audios por campaña.
- Pipeline automático:
  1. Subida del audio.
  2. Transcripción diarizada (ElevenLabs).
  3. Evaluación por parámetro (OpenAI).
  4. Persistencia de resultados en MySQL.
- Pantalla de reportes con filtros por campaña, fecha y estado.
- Detalle de cada audio con transcripción y resultados de evaluación.
- Configuración de API keys desde panel admin.
- Cambio de contraseña desde perfil de usuario.

## Requisitos
- Node.js 18+
- MySQL 8+

## Configuración
```bash
cp .env.example .env
npm install
```

Crear DB y tablas:
```bash
mysql -u root -p < sql/schema.sql
```

## Usuario inicial
- Email: `admin@speech.local`
- Password: `admin123`
- Si no entra por hash inicial viejo, el login permite una sola vez el fallback configurado por variables `ADMIN_FALLBACK_EMAIL` y `ADMIN_FALLBACK_PASSWORD` y actualiza el hash automáticamente.

## Ejecutar
```bash
npm start
```

Luego abrir `http://localhost:3000`.

### Si ves "Credenciales inválidas" con el admin
Puedes forzar una nueva clave en MySQL con un hash bcrypt generado localmente:
```bash
node -e "const bcrypt=require('bcryptjs'); bcrypt.hash('NuevaClave123!',10).then(console.log)"
```
Luego actualiza:
```sql
UPDATE users SET password_hash = "<HASH_BCRYPT>" WHERE email = "admin@speech.local";
```
