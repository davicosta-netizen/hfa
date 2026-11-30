class BreathingVideo {
  final String youtubeId;
  final String title;
  final String duration;
  final String description;
  final List<String> steps;

  const BreathingVideo({
    required this.youtubeId,
    required this.title,
    required this.duration,
    required this.description,
    required this.steps,
  });
}

const List<BreathingVideo> breathingVideos = [
  BreathingVideo(
    youtubeId: 'hHGk8_b8PVw',
    title: 'Respiração 4-7-8 para acalmar a mente',
    duration: '9 min',
    description:
        'Prática guiada da respiração 4-7-8, uma técnica de pranayama muito usada '
        'para reduzir ansiedade e estresse e para relaxar antes de dormir. '
        'O segredo é a expiração longa, que ajuda o corpo a desacelerar.',
    steps: [
      'Sente-se com a coluna reta ou deite-se confortavelmente.',
      'Inspire pelo nariz contando até 4.',
      'Segure o ar nos pulmões contando até 7.',
      'Expire lentamente pela boca contando até 8.',
      'Repita o ciclo de 3 a 4 vezes.',
    ],
  ),
  BreathingVideo(
    youtubeId: 'y1HTRArPo_0',
    title: 'Técnica 4-7-8 em 60 segundos',
    duration: '1 min',
    description:
        'Versão rápida para quem está começando ou precisa de uma pausa no meio '
        'do dia. Em um minuto você aprende o ritmo da respiração e já pode '
        'praticar em qualquer lugar tranquilo.',
    steps: [
      'Respire sem pressa e sem forçar.',
      'Se o tempo de 7 segundos ficar difícil, diminua o ritmo mas mantenha a proporção 4-7-8.',
      'Pratique uma vez por dia para criar o hábito.',
    ],
  ),
  BreathingVideo(
    youtubeId: 'oOrfczaDMwQ',
    title: 'Meditação guiada para iniciantes',
    duration: '10 min',
    description:
        'Meditação guiada de cerca de 10 minutos para relaxar, recentrar e '
        'se reconectar consigo mesmo. Ideal para quem nunca meditou: basta '
        'acompanhar a voz e levar a atenção para a respiração.',
    steps: [
      'Escolha um lugar silencioso e sente-se com conforto.',
      'Feche os olhos e perceba o ar entrando e saindo.',
      'Quando a mente se distrair, volte gentilmente para a respiração.',
      'Ao terminar, abra os olhos devagar.',
    ],
  ),
  BreathingVideo(
    youtubeId: 'l6kLchMZM78',
    title: 'Mindfulness: meditação guiada de 10 minutos',
    duration: '10 min',
    description:
        'Prática de atenção plena (mindfulness) de 10 minutos. Mindfulness é '
        'a capacidade de estar totalmente presente, ciente de onde você está '
        'e do que está acontecendo ao redor, sem julgamentos.',
    steps: [
      'Observe seus pensamentos como nuvens passando.',
      'Sinta o corpo: pés, pernas, costas, ombros.',
      'Retorne sempre ao ponto de apoio: a respiração.',
    ],
  ),
];

/// Música relaxante sugerida para ouvir durante a respiração.
class RelaxingMusic {
  final String youtubeId;
  final String title;
  final String duration;
  final String description;

  const RelaxingMusic({
    required this.youtubeId,
    required this.title,
    required this.duration,
    required this.description,
  });
}

const List<RelaxingMusic> relaxingMusic = [
  RelaxingMusic(
    youtubeId: 'ExsYQCTxAQA',
    title: 'Relaxamento profundo: música e respiração',
    duration: '1 h',
    description:
        'Faixa criada para guiar a respiração e acalmar a mente. É a '
        'sugestão ideal para praticar a respiração 4-7-8 ou a respiração '
        'diafragmática.',
  ),
  RelaxingMusic(
    youtubeId: 'ZRdpiKAjkzQ',
    title: 'Piano instrumental relaxante',
    duration: 'Piano',
    description:
        'Piano suave e envolvente para meditar, fazer yoga ou apenas '
        'ter um momento de paz.',
  ),
  RelaxingMusic(
    youtubeId: 'zxdGLOta7vM',
    title: 'Música instrumental para relaxar e meditar',
    duration: '2 h',
    description:
        'Duas horas de música instrumental tranquila, boa para sessões '
        'longas de meditação ou para relaxar antes de dormir.',
  ),
];
