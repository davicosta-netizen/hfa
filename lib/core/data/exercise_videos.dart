/// Vídeo explicativo de um exercício.
///
/// Para trocar ou acrescentar um vídeo, use o nome do exercício (igual ao que
/// aparece em `workouts.dart`) como chave do mapa [exerciseVideos] e coloque o
/// ID do YouTube (o que vem depois de `watch?v=`).
/// Exercícios sem `youtubeId` abrem uma busca no YouTube.
class ExerciseVideo {
  final String? youtubeId;
  final String? note; // aviso exibido sob o vídeo
  final String? howTo; // explicação curta em texto
  const ExerciseVideo({this.youtubeId, this.note, this.howTo});
}

const String _homeNote =
    'Este vídeo mostra treinos com materiais caseiros. Procure nele o '
    'movimento parecido com o descrito abaixo.';

const Map<String, ExerciseVideo> exerciseVideos = {
  // ---- Academia ----
  'Supino reto (barra ou halteres)': ExerciseVideo(youtubeId: 'GiyJVLfdGhY'),
  'Agachamento livre ou no Smith': ExerciseVideo(youtubeId: 'bxq2eVZl9nY'),
  'Leg press 45°': ExerciseVideo(youtubeId: 'itJDw9I1qu4'),
  'Puxada frontal': ExerciseVideo(youtubeId: 'BOW9my4J_ek'),

  // ---- Peso do corpo ----
  'Agachamento livre': ExerciseVideo(youtubeId: 'bxq2eVZl9nY'),
  'Flexão de braços (joelhos no chão)': ExerciseVideo(youtubeId: 'HaaWL7Gt4Cs'),
  'Flexão de braços': ExerciseVideo(youtubeId: 'Azw6BZ8-wSM'),

  // ---- Improvisados (em casa) ----
  'Agachamento com cadeira (sentar e levantar)': ExerciseVideo(
    youtubeId: 'gvZVma9k2pA',
    note: _homeNote,
    howTo: 'Fique de pé de frente para uma cadeira firme, com os pés na '
        'largura dos ombros. Desça o quadril para trás até encostar de leve '
        'no assento e levante sem se jogar. Mantenha o peito aberto.',
  ),
  'Passagem de ombros com vassoura': ExerciseVideo(
    youtubeId: 'SL09JRmnlTc',
    note: _homeNote,
    howTo: 'Segure o cabo da vassoura com as mãos bem abertas. Com os braços '
        'esticados, leve a vassoura da frente das coxas até atrás do corpo '
        'e volte, devagar. Abra mais as mãos se sentir desconforto.',
  ),
  'Bom dia com vassoura nas costas': ExerciseVideo(
    youtubeId: 'SL09JRmnlTc',
    note: _homeNote,
    howTo: 'Apoie a vassoura nas costas, atrás dos ombros. Com os joelhos '
        'levemente dobrados, incline o tronco para a frente com as costas '
        'retas e volte à posição inicial apertando o bumbum.',
  ),
  'Agachamento com balde junto ao peito': ExerciseVideo(
    howTo: 'Segure um balde com um pouco de água ou areia junto ao peito, '
        'com as duas mãos. Agache mantendo os calcanhares no chão e as '
        'costas retas e levante. Comece com pouco peso.',
  ),
  'Remada com balde ou mochila': ExerciseVideo(
    youtubeId: 'k7F5bWzqe2k',
    note: _homeNote,
    howTo: 'Incline o tronco com as costas retas, segurando o balde (ou a '
        'mochila com livros) com uma mão. Puxe-o em direção ao quadril, '
        'levando o cotovelo para trás, e desça devagar.',
  ),
  'Flexão inclinada apoiada na cadeira': ExerciseVideo(
    youtubeId: 'gvZVma9k2pA',
    note: _homeNote,
    howTo: 'Apoie as mãos no assento de uma cadeira bem firme (encostada na '
        'parede) com o corpo em linha reta. Dobre os cotovelos até o peito '
        'se aproximar do assento e empurre de volta.',
  ),
  'Mergulho de tríceps na cadeira': ExerciseVideo(
    youtubeId: 'gvZVma9k2pA',
    note: _homeNote,
    howTo: 'Sentado na borda de uma cadeira firme (encostada na parede), '
        'apoie as mãos ao lado do quadril e tire o bumbum do assento. Dobre '
        'os cotovelos para trás e estique de novo.',
  ),
  'Rosca com garrafas de água': ExerciseVideo(
    youtubeId: 'IGF6lTHey0Q',
    note: _homeNote,
    howTo: 'Segure uma garrafa cheia em cada mão, com os cotovelos junto ao '
        'corpo. Dobre os cotovelos levando as garrafas aos ombros e desça '
        'com controle.',
  ),
  'Elevação lateral com garrafas': ExerciseVideo(
    youtubeId: 'IGF6lTHey0Q',
    note: _homeNote,
    howTo: 'Em pé, com uma garrafa em cada mão, eleve os braços para os '
        'lados até a altura dos ombros e desça devagar, sem balançar o '
        'tronco.',
  ),
  'Afundo com mochila nas costas': ExerciseVideo(
    youtubeId: 'k7F5bWzqe2k',
    note: _homeNote,
    howTo: 'Com uma mochila com livros nas costas, dê um passo à frente e '
        'dobre os dois joelhos até quase tocar o joelho de trás no chão. '
        'Empurre o chão para voltar e troque de perna.',
  ),
  'Mountain climber com toalha no chão': ExerciseVideo(
    howTo: 'Em posição de prancha, com os pés sobre uma toalha em piso liso, '
        'deslize um joelho em direção ao peito e troque de perna, alternando '
        'rápido e mantendo o quadril baixo.',
  ),
  'Elevação de panturrilha no degrau': ExerciseVideo(
    howTo: 'Apoie a ponta dos pés na beirada de um degrau, segurando no '
        'corrimão ou na parede. Suba o máximo que conseguir nas pontas dos '
        'pés e desça devagar até esticar a panturrilha.',
  ),
  'Cadeira invisível na parede': ExerciseVideo(
    howTo: 'Encoste as costas na parede e desça como se fosse sentar, com '
        'os joelhos dobrados em 90°. Segure a posição pelo tempo indicado '
        'respirando normalmente.',
  ),
};

ExerciseVideo exerciseVideoFor(String exerciseName) =>
    exerciseVideos[exerciseName] ?? const ExerciseVideo();

String youtubeSearchUrl(String query) =>
    'https://www.youtube.com/results?search_query=${Uri.encodeQueryComponent(query)}';

String youtubeWatchUrl(String id) => 'https://www.youtube.com/watch?v=$id';
