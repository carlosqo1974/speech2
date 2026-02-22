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

## Ejecutar
```bash
npm start
```

Luego abrir `http://localhost:3000`.
