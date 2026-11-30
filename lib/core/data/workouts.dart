class Exercise {
  final String name;
  final String detail; // séries x repetições / tempo
  const Exercise(this.name, this.detail);
}

class WorkoutDay {
  final String title; // ex.: "Treino A"
  final String focus; // ex.: "Peito, ombros e tríceps"
  final List<Exercise> exercises;
  const WorkoutDay(this.title, this.focus, this.exercises);
}

class WorkoutPlan {
  final String name;
  final String intro;
  final List<WorkoutDay> days;
  final List<String> tips;
  const WorkoutPlan({
    required this.name,
    required this.intro,
    required this.days,
    required this.tips,
  });
}

/// Treino de academia sugerido (divisão ABC, 3x por semana).
const WorkoutPlan gymPlan = WorkoutPlan(
  name: 'Treino HFA – Academia',
  intro: 'Divisão ABC para iniciantes e intermediários. Faça 3 vezes por '
      'semana (por exemplo: segunda, quarta e sexta), com um dia de descanso '
      'entre os treinos. Antes de começar, aqueça 5 a 10 minutos na esteira '
      'ou bicicleta.',
  days: [
    WorkoutDay('Treino A', 'Peito, ombros e tríceps', [
      Exercise('Supino reto (barra ou halteres)', '4 x 8-12'),
      Exercise('Supino inclinado com halteres', '3 x 10-12'),
      Exercise('Crucifixo na máquina (peck deck)', '3 x 12-15'),
      Exercise('Desenvolvimento com halteres', '3 x 10-12'),
      Exercise('Elevação lateral', '3 x 12-15'),
      Exercise('Tríceps na polia (corda)', '3 x 12'),
      Exercise('Tríceps testa', '3 x 10-12'),
    ]),
    WorkoutDay('Treino B', 'Costas, bíceps e abdômen', [
      Exercise('Puxada frontal', '4 x 8-12'),
      Exercise('Remada baixa (triângulo)', '3 x 10-12'),
      Exercise('Remada curvada ou na máquina', '3 x 10-12'),
      Exercise('Crucifixo inverso', '3 x 12-15'),
      Exercise('Rosca direta', '3 x 10-12'),
      Exercise('Rosca martelo', '3 x 12'),
      Exercise('Prancha abdominal', '3 x 30-45 s'),
    ]),
    WorkoutDay('Treino C', 'Pernas e glúteos', [
      Exercise('Agachamento livre ou no Smith', '4 x 8-12'),
      Exercise('Leg press 45°', '3 x 10-12'),
      Exercise('Cadeira extensora', '3 x 12-15'),
      Exercise('Mesa flexora', '3 x 12'),
      Exercise('Stiff com halteres', '3 x 10-12'),
      Exercise('Panturrilha em pé', '4 x 15'),
      Exercise('Abdominal na máquina', '3 x 15'),
    ]),
  ],
  tips: [
    'Descanse de 60 a 90 segundos entre as séries.',
    'Escolha uma carga que permita terminar a série com 1 ou 2 repetições sobrando.',
    'Priorize a técnica antes de aumentar o peso.',
    'Beba água durante o treino e alongue ao final.',
    'Peça orientação a um profissional de educação física e, se tiver '
        'qualquer condição de saúde, consulte um médico antes de começar.',
  ],
);

/// Exercícios sugeridos usando apenas o peso do corpo.
const WorkoutPlan bodyweightPlan = WorkoutPlan(
  name: 'Exercícios HFA – Peso do corpo',
  intro: 'Não precisa de equipamento nem de academia: só de um espaço no '
      'chão. Faça cada exercício em circuito e, ao terminar todos, descanse '
      '1 minuto e repita (2 a 3 voltas).',
  days: [
    WorkoutDay('Corpo inteiro', 'Iniciante · 3 voltas', [
      Exercise('Aquecimento: polichinelos', '40 s'),
      Exercise('Agachamento livre', '15 repetições'),
      Exercise('Flexão de braços (joelhos no chão)', '8-10 repetições'),
      Exercise('Afundo alternado', '10 por perna'),
      Exercise('Ponte de glúteos', '15 repetições'),
      Exercise('Prancha', '30 s'),
      Exercise('Superman (extensão lombar)', '12 repetições'),
    ]),
    WorkoutDay('Cardio e core', 'Intermediário · 3 voltas', [
      Exercise('Polichinelos', '45 s'),
      Exercise('Corrida parada (joelhos altos)', '45 s'),
      Exercise('Agachamento com salto', '12 repetições'),
      Exercise('Flexão de braços', '12-15 repetições'),
      Exercise('Mountain climber', '30 s'),
      Exercise('Abdominal bicicleta', '20 repetições'),
      Exercise('Prancha lateral', '30 s de cada lado'),
    ]),
    WorkoutDay('Mobilidade e relaxamento', 'Todos os níveis · 1 volta', [
      Exercise('Gato-vaca', '10 repetições'),
      Exercise('Posição da criança', '30 s'),
      Exercise('Rotação de tronco deitado', '10 de cada lado'),
      Exercise('Alongamento de quadríceps', '30 s por perna'),
      Exercise('Alongamento posterior da coxa', '30 s por perna'),
      Exercise('Postura da árvore (yoga)', '30 s de cada lado'),
      Exercise('Respiração profunda', '1 minuto'),
    ]),
    WorkoutDay('Improvisados', 'Em casa, com o que você tiver · 2 a 3 voltas', [
      Exercise('Agachamento com cadeira (sentar e levantar)', '3 x 12-15'),
      Exercise('Passagem de ombros com vassoura', '10 repetições'),
      Exercise('Bom dia com vassoura nas costas', '12 repetições'),
      Exercise('Agachamento com balde junto ao peito', '12 repetições'),
      Exercise('Remada com balde ou mochila', '10 por braço'),
      Exercise('Flexão inclinada apoiada na cadeira', '10-12 repetições'),
      Exercise('Mergulho de tríceps na cadeira', '10-12 repetições'),
      Exercise('Rosca com garrafas de água', '12-15 repetições'),
      Exercise('Elevação lateral com garrafas', '12 repetições'),
      Exercise('Afundo com mochila nas costas', '10 por perna'),
      Exercise('Mountain climber com toalha no chão', '30 s'),
      Exercise('Elevação de panturrilha no degrau', '15 repetições'),
      Exercise('Cadeira invisível na parede', '30-45 s'),
    ]),
  ],
  tips: [
    'Nos exercícios improvisados, use cadeiras bem firmes (encostadas na '
        'parede), piso antiderrapante e comece com pouco peso nos baldes e '
        'mochilas.',
    'Faça os movimentos devagar e com controle.',
    'Pare se sentir dor (cansaço muscular é normal, dor não).',
    'Para facilitar, reduza as repetições; para dificultar, aumente as voltas.',
    'Se tiver qualquer condição de saúde, consulte um médico antes de começar.',
  ],
);

class MaterialSection {
  final String title;
  final String text;
  const MaterialSection(this.title, this.text);
}

const List<MaterialSection> breathingMaterial = [
  MaterialSection('Por que respirar melhor?',
      'A respiração lenta e profunda ativa o sistema nervoso parassimpático, '
      'responsável pelo relaxamento e pela recuperação do corpo.'),
  MaterialSection('Respiração diafragmática',
      'Deite-se ou sente-se, coloque uma mão na barriga e inspire pelo nariz '
      'deixando a barriga subir. Expire devagar pela boca. Pratique por 5 a '
      '10 minutos.'),
  MaterialSection('Respiração quadrada',
      'Inspire contando até 4, segure por 4, expire por 4 e segure vazio por 4. '
      'Repita por alguns minutos para recuperar o foco.'),
  MaterialSection('Dicas para meditar',
      'Escolha um horário fixo, comece com 5 minutos e aumente aos poucos. '
      'Se a mente divagar, é normal: apenas volte para a respiração.'),
  MaterialSection('Atenção',
      'Estas práticas ajudam no bem-estar, mas não substituem o '
      'acompanhamento de médicos ou psicólogos.'),
];

const List<MaterialSection> gymMaterial = [
  MaterialSection('Aquecimento',
      'Dedique 5 a 10 minutos a um exercício leve (esteira, bicicleta) e a '
      'séries leves do primeiro exercício antes de usar carga de trabalho.'),
  MaterialSection('Progressão de carga',
      'Quando conseguir fazer todas as repetições com boa técnica, aumente o '
      'peso em pequenos passos (2 a 5%).'),
  MaterialSection('Descanso e sono',
      'Os músculos crescem durante o descanso. Durma de 7 a 9 horas e respeite '
      'os dias de recuperação.'),
  MaterialSection('Alimentação e hidratação',
      'Beba água ao longo do dia e mantenha refeições equilibradas com '
      'proteínas, carboidratos e gorduras boas.'),
  MaterialSection('Segurança',
      'Use um parceiro de treino ou o apoio da máquina em cargas altas e '
      'peça ajuda ao instrutor para ajustar os equipamentos.'),
];

const List<MaterialSection> bodyweightMaterial = [
  MaterialSection('Comece pelo básico',
      'Agachamento, flexão, prancha e ponte de glúteos trabalham o corpo todo '
      'e podem ser adaptados a qualquer nível.'),
  MaterialSection('Como progredir',
      'Aumente as repetições, faça mais voltas, diminua o descanso ou escolha '
      'versões mais difíceis do exercício.'),
  MaterialSection('Constância vale mais que intensidade',
      'Três a cinco sessões curtas por semana trazem mais resultado do que um '
      'único treino exaustivo.'),
  MaterialSection('Alongamento',
      'Reserve 5 minutos no final para alongar os músculos trabalhados e '
      'normalizar a respiração.'),
  MaterialSection('Ao ar livre',
      'Praças e parques são ótimos lugares para treinar. Hidrate-se e use '
      'protetor solar nos treinos de dia.'),
];
