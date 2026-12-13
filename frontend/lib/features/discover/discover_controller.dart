import 'package:signals/signals.dart';
import '../../shared/models/comment.dart';
import '../../shared/models/ong_profile.dart';
import '../../shared/models/post.dart';
import '../profile/profile_controller.dart';

final discoverPosts = signal<List<Post>>([
  Post(
    id: 'd1',
    authorName: 'Programa Amor Pet',
    authorAvatarAsset: 'assets/images/logos/amor_pet_logo.png',
    category: 'Animais',
    timeAgo: 'Há 4 hrs',
    imageAsset: '',
    caption:
        'Nossa campanha de adoção foi um sucesso!! Obrigado a todos pela dedicação e esforço para dar um novo lar para nossos pets.',
    likes: 40,
    comments: const [
      Comment(
        id: 'd1-c1',
        authorName: 'Carla Mendes',
        text: 'Adorei ver os pets encontrando um novo lar!',
      ),
    ],
  ),
  Post(
    id: 'd2',
    authorName: 'Sementes do Amanhã',
    authorAvatarAsset: 'assets/images/logos/sementes_logo.png',
    category: 'Crianças',
    timeAgo: '1 dia atrás',
    imageAsset: 'assets/images/posts/natal_campanha_post.png',
    caption:
        'Neste Natal, a ONG Sementes do Amanhã vai apadrinhar crianças da nossa comunidade.',
    likes: 56,
    comments: const [
      Comment(
        id: 'd2-c1',
        authorName: 'João Pedro Santos',
        text: 'Iniciativa maravilhosa, parabéns!',
      ),
    ],
  ),
  Post(
    id: 'd3',
    authorName: 'Vida Animal - ONG',
    authorAvatarAsset: 'assets/images/logos/vida_animal_logo.png',
    category: 'Animais',
    timeAgo: '2 dias atrás',
    imageAsset: 'assets/images/posts/canil_post.png',
    caption:
        'Resgatamos mais 5 cãezinhos essa semana, todos já estão vacinados e disponíveis para adoção.',
    likes: 73,
    comments: const [
      Comment(
        id: 'd3-c1',
        authorName: 'Maria Tereza da Silva',
        text: 'Quero saber como funciona o processo de adoção!',
      ),
    ],
  ),
  Post(
    id: 'd4',
    authorName: 'Paróquia Santo Antônio',
    authorAvatarAsset: 'assets/images/logos/paroquia_logo.png',
    category: 'Alimentação',
    timeAgo: '3 dias atrás',
    imageAsset: '',
    caption:
        'Abrimos inscrições para voluntários do nosso bazar de roupas solidário deste mês.',
    likes: 29,
    comments: const [
      Comment(
        id: 'd4-c1',
        authorName: 'Carla Mendes',
        text: 'Quero participar, onde faço a inscrição?',
      ),
    ],
  ),
  Post(
    id: 'd5',
    authorName: 'Mãos que Plantam',
    authorAvatarAsset: 'assets/images/logos/maos_plantam_logo.jpg',
    category: 'Meio Ambiente',
    timeAgo: '3 dias atrás',
    imageAsset: 'assets/images/posts/maos_plantam_post.jpg',
    caption:
        'Já passamos de 2.000 mudas plantadas neste ano! Junte-se ao próximo mutirão.',
    likes: 51,
    comments: const [],
  ),
  Post(
    id: 'd6',
    authorName: 'Idosos com Carinho',
    authorAvatarAsset: 'assets/images/logos/idosos_carinho_logo.jpg',
    category: 'Idosos',
    timeAgo: '4 dias atrás',
    imageAsset: '',
    caption:
        'Buscamos voluntários para acompanhar idosos em consultas médicas durante a semana.',
    likes: 19,
    comments: const [
      Comment(
        id: 'd6-c1',
        authorName: 'João Pedro Santos',
        text: 'Tenho disponibilidade nas terças, como posso ajudar?',
      ),
    ],
  ),
  Post(
    id: 'd7',
    authorName: 'Esporte para Todos',
    authorAvatarAsset: 'assets/images/logos/esporte_todos_logo.jpg',
    category: 'Esporte',
    timeAgo: '5 dias atrás',
    imageAsset: 'assets/images/posts/esporte_todos_post.jpg',
    caption:
        'Nosso time de vôlei mirim disputou o primeiro torneio regional esse fim de semana!',
    likes: 44,
    comments: const [],
  ),
  Post(
    id: 'd8',
    authorName: 'Biblioteca Viva',
    authorAvatarAsset: 'assets/images/logos/biblioteca_viva_logo.jpg',
    category: 'Educação',
    timeAgo: '6 dias atrás',
    imageAsset: 'assets/images/posts/biblioteca_viva_post.jpg',
    caption:
        'Inauguramos o cantinho de leitura infantil! Venha conhecer no nosso próximo evento aberto.',
    likes: 27,
    comments: const [
      Comment(
        id: 'd8-c1',
        authorName: 'Maria Tereza da Silva',
        text: 'Que fofura, vou levar meus netos para conhecer!',
      ),
    ],
  ),
  Post(
    id: 'd9',
    authorName: 'Abrigo Esperança',
    authorAvatarAsset: 'assets/images/logos/abrigo_esperanca_logo.jpg',
    category: 'Assistência Social',
    timeAgo: '1 semana atrás',
    imageAsset: '',
    caption:
        'Campanha do agasalho prorrogada até o fim do mês — toda doação ajuda a aquecer alguém.',
    likes: 35,
    comments: const [],
  ),
  Post(
    id: 'd10',
    authorName: 'Mar Limpo',
    authorAvatarAsset: 'assets/images/logos/mar_limpo_logo.jpg',
    category: 'Meio Ambiente',
    timeAgo: '1 semana atrás',
    imageAsset: 'assets/images/posts/mar_limpo_post.jpg',
    caption:
        'Próximo mutirão de limpeza será na Praia do Farol — inscrições abertas no nosso site.',
    likes: 22,
    comments: const [
      Comment(
        id: 'd10-c1',
        authorName: 'Carla Mendes',
        text: 'Já me inscrevi, até sábado!',
      ),
    ],
  ),
]);

final searchQuery = signal<String>('');

/// Categoria/causa selecionada no filtro (ícone `tune`). `null` = todas.
final selectedCategory = signal<String?>(null);

/// Período (início/fim) selecionado no filtro para buscar eventos das ONGs.
final eventRangeStart = signal<DateTime?>(null);
final eventRangeEnd = signal<DateTime?>(null);

bool get hasActiveEventRange =>
    eventRangeStart.value != null && eventRangeEnd.value != null;

/// Categorias disponíveis para o filtro, extraídas dos posts mock.
List<String> get availableCategories =>
    discoverPosts.value.map((post) => post.category).toSet().toList()..sort();

void clearDiscoverFilters() {
  selectedCategory.value = null;
  eventRangeStart.value = null;
  eventRangeEnd.value = null;
}

final filteredDiscoverPosts = computed(() {
  final query = searchQuery.value.trim().toLowerCase();
  final category = selectedCategory.value;

  return discoverPosts.value.where((post) {
    final matchesQuery =
        query.isEmpty ||
        post.authorName.toLowerCase().contains(query) ||
        post.caption.toLowerCase().contains(query);
    final matchesCategory = category == null || post.category == category;
    return matchesQuery && matchesCategory;
  }).toList();
});

class MatchedEvent {
  const MatchedEvent({required this.ong, required this.event});

  final OngProfile ong;
  final OngEvent event;
}

/// Eventos de todas as ONGs (próprio + banco de terceiros) cuja data cai no
/// período selecionado pelo filtro (`eventRangeStart`/`eventRangeEnd`).
final matchingEvents = computed<List<MatchedEvent>>(() {
  final start = eventRangeStart.value;
  final end = eventRangeEnd.value;
  if (start == null || end == null) return const [];

  final endOfDay = DateTime(end.year, end.month, end.day, 23, 59, 59);
  final results = <MatchedEvent>[];
  for (final ong in allOngProfiles) {
    for (final event in ong.events) {
      if (!event.date.isBefore(start) && !event.date.isAfter(endOfDay)) {
        results.add(MatchedEvent(ong: ong, event: event));
      }
    }
  }
  results.sort((a, b) => a.event.date.compareTo(b.event.date));
  return results;
});
