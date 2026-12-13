import 'package:signals/signals.dart';
import '../../shared/models/comment.dart';
import '../../shared/models/post.dart';

final posts = signal<List<Post>>([
  Post(
    id: '1',
    authorName: 'Vida Animal - ONG',
    authorAvatarAsset: 'assets/images/logos/vida_animal_logo.png',
    category: 'Animais',
    timeAgo: 'Há 5 mins',
    imageAsset: 'assets/images/posts/canil_post.png',
    caption: 'Mais um canil pronto para abrigar nossos cãezinhos.💗',
    likes: 21,
    comments: const [
      Comment(
        id: 'h1-c1',
        authorName: 'Carla Mendes',
        text: 'Que lindo, parabéns pelo trabalho! 💗',
      ),
      Comment(
        id: 'h1-c2',
        authorName: 'João Pedro Santos',
        text: 'Como posso ajudar com doações?',
      ),
    ],
  ),
  Post(
    id: '2',
    authorName: 'Paróquia Santo Antônio',
    authorAvatarAsset: 'assets/images/logos/paroquia_logo.png',
    category: 'Alimentação',
    timeAgo: 'Há 2 hrs',
    imageAsset: '',
    caption:
        'Muito obrigado a todos pela participação na distribuição das marmitas ontem. Nossa paróquia vem trabalhando duro para levar comida para os que mais precisam de nosso apoio.',
    likes: 38,
    comments: const [
      Comment(
        id: 'h2-c1',
        authorName: 'Maria Tereza da Silva',
        text: 'Fiquem com Deus, obrigada por tudo que fazem!',
      ),
    ],
  ),
  Post(
    id: '3',
    authorName: 'Programa Amor Pet',
    authorAvatarAsset: 'assets/images/logos/amor_pet_logo.png',
    category: 'Animais',
    timeAgo: 'Há 6 hrs',
    imageAsset: '',
    caption:
        'Mutirão de castração marcado para o próximo sábado! Vagas limitadas, garanta a sua para o seu pet.',
    likes: 17,
    comments: const [
      Comment(
        id: 'h3-c1',
        authorName: 'João Pedro Santos',
        text: 'Já marquei a minha vaga, valeu pela iniciativa!',
      ),
    ],
  ),
  Post(
    id: '4',
    authorName: 'Sementes do Amanhã',
    authorAvatarAsset: 'assets/images/logos/sementes_logo.png',
    category: 'Crianças',
    timeAgo: '1 dia atrás',
    imageAsset: 'assets/images/posts/natal_campanha_post.png',
    caption:
        'Encerramos a campanha de apadrinhamento com 32 crianças atendidas neste Natal!',
    likes: 64,
    comments: const [
      Comment(
        id: 'h4-c1',
        authorName: 'Carla Mendes',
        text: 'Que alegria saber disso, parabéns a todos os envolvidos!',
      ),
    ],
  ),
  Post(
    id: '5',
    authorName: 'Mãos que Plantam',
    authorAvatarAsset: 'assets/images/logos/maos_plantam_logo.jpg',
    category: 'Meio Ambiente',
    timeAgo: '1 dia atrás',
    imageAsset: 'assets/images/posts/maos_plantam_post.jpg',
    caption:
        'Plantamos mais 200 mudas nativas na nascente do Rio Cafezal esse fim de semana!',
    likes: 47,
    comments: const [
      Comment(
        id: 'h5-c1',
        authorName: 'Maria Tereza da Silva',
        text: 'Trabalho incrível, a próxima eu quero participar!',
      ),
    ],
  ),
  Post(
    id: '6',
    authorName: 'Idosos com Carinho',
    authorAvatarAsset: 'assets/images/logos/idosos_carinho_logo.jpg',
    category: 'Idosos',
    timeAgo: '2 dias atrás',
    imageAsset: '',
    caption:
        'Nossa roda de conversa de domingo reuniu mais de 30 idosos da comunidade. Em breve, novas datas!',
    likes: 25,
    comments: const [],
  ),
  Post(
    id: '7',
    authorName: 'Esporte para Todos',
    authorAvatarAsset: 'assets/images/logos/esporte_todos_logo.jpg',
    category: 'Esporte',
    timeAgo: '2 dias atrás',
    imageAsset: 'assets/images/posts/esporte_todos_post.jpg',
    caption:
        'Abrimos novas turmas de futebol e vôlei gratuitas para crianças de 7 a 14 anos!',
    likes: 53,
    comments: const [
      Comment(
        id: 'h7-c1',
        authorName: 'João Pedro Santos',
        text: 'Vou inscrever meu sobrinho, parabéns pelo projeto!',
      ),
    ],
  ),
  Post(
    id: '8',
    authorName: 'Biblioteca Viva',
    authorAvatarAsset: 'assets/images/logos/biblioteca_viva_logo.jpg',
    category: 'Educação',
    timeAgo: '3 dias atrás',
    imageAsset: 'assets/images/posts/biblioteca_viva_post.jpg',
    caption:
        'Recebemos uma doação de mais de 500 livros! A biblioteca comunitária está cada vez mais completa.',
    likes: 31,
    comments: const [],
  ),
  Post(
    id: '9',
    authorName: 'Abrigo Esperança',
    authorAvatarAsset: 'assets/images/logos/abrigo_esperanca_logo.jpg',
    category: 'Assistência Social',
    timeAgo: '4 dias atrás',
    imageAsset: '',
    caption:
        'Nesta semana servimos mais de 300 refeições e ofertamos pernoite seguro para quem precisa. Continue apoiando!',
    likes: 42,
    comments: const [
      Comment(
        id: 'h9-c1',
        authorName: 'Carla Mendes',
        text: 'Como posso fazer uma doação de cobertores?',
      ),
    ],
  ),
  Post(
    id: '10',
    authorName: 'Mar Limpo',
    authorAvatarAsset: 'assets/images/logos/mar_limpo_logo.jpg',
    category: 'Meio Ambiente',
    timeAgo: '5 dias atrás',
    imageAsset: 'assets/images/posts/mar_limpo_post.jpg',
    caption:
        'Mutirão de limpeza recolheu mais de 80kg de lixo na orla esse mês. Obrigado a todos os voluntários!',
    likes: 36,
    comments: const [],
  ),
]);
