async function transcribeWithElevenLabs({ apiKey, audioPath }) {
  if (!apiKey) {
    return {
      transcript: 'Transcripción simulada: el cliente consulta por un cobro no reconocido y el agente brinda una solución.',
      diarization: [
        { speaker: 'Agente', text: 'Gracias por llamar, ¿en qué puedo ayudarte?' },
        { speaker: 'Cliente', text: 'Tengo un cobro no reconocido.' },
        { speaker: 'Agente', text: 'Vamos a revisarlo de inmediato.' }
      ]
    };
  }

  const url = 'https://api.elevenlabs.io/v1/speech-to-text';
  const formData = new FormData();
  const fs = require('fs');
  formData.append('file', fs.createReadStream(audioPath));
  formData.append('model_id', 'scribe_v1');
  formData.append('diarize', 'true');

  const response = await fetch(url, {
    method: 'POST',
    headers: { 'xi-api-key': apiKey },
    body: formData
  });

  if (!response.ok) {
    const errorText = await response.text();
    throw new Error(`ElevenLabs error: ${response.status} ${errorText}`);
  }

  const data = await response.json();
  const turns = (data.words || []).map((w) => ({
    speaker: w.speaker_id || 'N/A',
    text: w.text || ''
  }));

  return {
    transcript: data.text || '',
    diarization: turns
  };
}

module.exports = { transcribeWithElevenLabs };
