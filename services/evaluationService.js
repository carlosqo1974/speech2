const OpenAI = require('openai');

async function evaluateParameter({ openAiApiKey, transcript, generalPrompt, parameter }) {
  if (!openAiApiKey) {
    if (parameter.result_type === 'discreto') {
      return {
        discrete_result: Math.random() > 0.5 ? 'Cumple' : 'No Cumple',
        free_result: null,
        reasoning: 'Resultado simulado por falta de API Key.'
      };
    }
    return {
      discrete_result: null,
      free_result: 'Resumen simulado: el agente atiende y resuelve la solicitud con tono cordial.',
      reasoning: 'Resultado simulado por falta de API Key.'
    };
  }

  const client = new OpenAI({ apiKey: openAiApiKey });
  const isDiscrete = parameter.result_type === 'discreto';
  const instruction = isDiscrete
    ? 'Responde solo con JSON: {"result":"Cumple|No Cumple","reasoning":"..."}'
    : 'Responde solo con JSON: {"result":"<texto libre>","reasoning":"..."}';

  const completion = await client.chat.completions.create({
    model: 'gpt-4o-mini',
    response_format: { type: 'json_object' },
    messages: [
      {
        role: 'system',
        content: `Eres auditor de calidad para contact center. ${instruction}`
      },
      {
        role: 'user',
        content: `Prompt general de campaña:\n${generalPrompt}\n\nParámetro a evaluar:\n${parameter.prompt}\n\nTranscripción:\n${transcript}`
      }
    ]
  });

  const parsed = JSON.parse(completion.choices[0].message.content || '{}');
  return {
    discrete_result: isDiscrete ? (parsed.result || 'No Cumple') : null,
    free_result: isDiscrete ? null : (parsed.result || ''),
    reasoning: parsed.reasoning || ''
  };
}

module.exports = { evaluateParameter };
