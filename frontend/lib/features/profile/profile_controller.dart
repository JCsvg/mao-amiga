import 'package:signals/signals.dart';
import '../../shared/models/ong_profile.dart';
import '../../shared/models/review.dart';
import '../../shared/models/user_profile.dart';

const _ownUserProfile = UserProfile(
  id: 'maria',
  name: 'Maria Tereza da Silva',
  avatarAsset: 'assets/images/avatars/maria_avatar.png',
  rating: 5,
  bio:
      'Tenho 68 anos, residente em Londrina, viúva e aposentada há cinco anos. '
      'Tenho um amor enorme por animais e estou pronta para ajudá-los o máximo possível. '
      'Também espero fazer parte de projetos de assistência a crianças e de distribuição de alimentos.',
  interests: ['#Animais', '#Crianças', '#Alimentação', '#Saúde'],
  recentHistory: [
    'Distribuição de Alimento em Paróquia Santo Antônio',
    'Campanha de Adoção em Vida Animal - ONG',
  ],
  fullHistory: [
    'Distribuição de Alimento em Paróquia Santo Antônio',
    'Campanha de Adoção em Vida Animal - ONG',
    'Mutirão de Castração em Vida Animal - ONG',
    'Arrecadação de ração em Vida Animal - ONG',
    'Bazar de roupas solidário em Paróquia Santo Antônio',
  ],
  followedOngIds: ['vida_animal', 'paroquia'],
  joinedEventIds: ['e1', 'e2'],
);

final _ownOngProfile = OngProfile(
  id: 'vida_animal',
  name: 'Vida Animal - ONG',
  coverAsset: 'assets/images/profile/ong_cover.png',
  badgeAsset: 'assets/images/profile/vida_animal_badge.png',
  rating: 5,
  category: 'Animais',
  about:
      'Somos uma ONG dedicada a cuidar de animais de rua, oferecendo resgate, reabilitação e '
      'lares amorosos por meio da adoção responsável. Promovemos eventos, campanhas de '
      'conscientização e ações solidárias para transformar vidas. Seja voluntário(a), doe e '
      'ajude a fazer a diferença!',
  events: [
    OngEvent(
      id: 'e1',
      date: DateTime(2026, 7, 15),
      title: 'Arrecadação de ração',
      time: '14h - 18h',
      location: 'Sede da Vida Animal - ONG',
      description:
          'Arrecadação de ração e itens de higiene para os animais resgatados. '
          'Pode ser entregue qualquer quantidade, toda doação ajuda!',
      imageAssets: ['assets/images/posts/canil_post.png'],
      attendees: ['Carla Mendes', 'João Pedro Santos'],
    ),
    OngEvent(
      id: 'e2',
      date: DateTime(2026, 7, 20),
      title: 'Campanha de adoção',
      time: '12h - 18h',
      location: 'Praça Cinco de Novembro, Centro - Londrina',
      description:
          'Feira de adoção responsável com cães e gatos resgatados, prontos para um novo lar. '
          'Equipe veterinária disponível para orientações.',
      imageAssets: [],
      attendees: ['Maria Tereza da Silva'],
    ),
  ],
  address: 'Av. Brasília, 3080 - Rodocentro, Londrina - PR, 86079-080',
  hours: 'Seg - Sex   08h - 20h',
  phone: '(43) 99876-5432',
  email: 'contato@vidaanimal.org.br',
  pixKey: 'contato@vidaanimal.org.br',
);

final userProfile = signal<UserProfile>(_ownUserProfile);

final ongProfile = signal<OngProfile>(_ownOngProfile);

/// Banco mock de perfis de terceiros (não logados), usado por telas que abrem
/// o perfil de outra pessoa (ex.: clicar no nome do autor de um post/notificação).
final thirdPartyUserProfiles = <UserProfile>[
  const UserProfile(
    id: 'joao',
    name: 'João Pedro Santos',
    rating: 4,
    bio:
        'Estudante de veterinária, 24 anos. Já fiz vaquinha pra ração e ajudo em '
        'mutirões de castração sempre que posso.',
    interests: ['#Animais', '#Educação'],
    recentHistory: ['Mutirão de Castração em Vida Animal - ONG'],
  ),
  const UserProfile(
    id: 'carla',
    name: 'Carla Mendes',
    rating: 5,
    bio:
        'Moro no Rodocentro, gosto de ajudar em campanhas de doação de alimentos '
        'e roupas no fim de ano.',
    interests: ['#Alimentação', '#Crianças'],
    recentHistory: ['Distribuição de Alimento em Paróquia Santo Antônio'],
  ),
  const UserProfile(
    id: 'roberto',
    name: 'José Roberto Souza',
    rating: 4,
    bio:
        'Engenheiro aposentado, 60 anos. Gosto de projetos de reflorestamento e '
        'mutirões de limpeza de praia.',
    interests: ['#MeioAmbiente'],
    recentHistory: ['Mutirão de Plantio em Mãos que Plantam'],
  ),
  const UserProfile(
    id: 'eduarda',
    name: 'Maria Eduarda Souza',
    rating: 5,
    bio:
        'Professora, 35 anos. Adoro ajudar em projetos de educação e leitura para crianças.',
    interests: ['#Educação', '#Crianças'],
    recentHistory: ['Doação de livros em Biblioteca Viva'],
  ),
];

final thirdPartyOngProfiles = <OngProfile>[
  OngProfile(
    id: 'amor_pet',
    name: 'Programa Amor Pet',
    badgeAsset: 'assets/images/logos/amor_pet_logo.png',
    rating: 5,
    category: 'Animais',
    about:
        'Cuidamos da castração e vacinação de animais em situação de rua na região '
        'norte de Londrina, com mutirões mensais gratuitos.',
    events: [
      OngEvent(
        id: 'e3',
        date: DateTime(2026, 7, 10),
        title: 'Mutirão de castração',
        time: '08h - 16h',
      ),
    ],
    address: 'Rua das Acácias, 540 - Jardim Bandeirantes, Londrina - PR',
    hours: 'Seg - Sáb   09h - 17h',
  ),
  OngProfile(
    id: 'paroquia',
    name: 'Paróquia Santo Antônio',
    badgeAsset: 'assets/images/logos/paroquia_logo.png',
    rating: 4,
    category: 'Alimentação',
    about:
        'Atuamos na distribuição de alimentos e roupas para famílias em situação de '
        'vulnerabilidade, com campanhas semanais na comunidade.',
    events: [
      OngEvent(
        id: 'e4',
        date: DateTime(2026, 12, 24),
        title: 'Ceia solidária',
        time: '18h - 22h',
      ),
    ],
    address: 'Praça Santo Antônio, 12 - Centro, Londrina - PR',
    hours: 'Ter - Dom   13h - 19h',
  ),
  OngProfile(
    id: 'maos_plantam',
    name: 'Mãos que Plantam',
    badgeAsset: 'assets/images/logos/maos_plantam_logo.jpg',
    rating: 5,
    category: 'Meio Ambiente',
    about:
        'Promovemos mutirões de reflorestamento em nascentes e áreas degradadas da região, com '
        'mudas nativas e oficinas de educação ambiental para a comunidade.',
    events: [
      OngEvent(
        id: 'e5',
        date: DateTime(2026, 8, 5),
        title: 'Mutirão de plantio',
        time: '08h - 12h',
      ),
    ],
    address: 'Rod. Celso Garcia Cid, km 5 - Zona Rural, Londrina - PR',
    hours: 'Sáb   07h - 13h',
  ),
  OngProfile(
    id: 'idosos_carinho',
    name: 'Idosos com Carinho',
    badgeAsset: 'assets/images/logos/idosos_carinho_logo.jpg',
    rating: 5,
    category: 'Idosos',
    about:
        'Oferecemos companhia, rodas de conversa e acompanhamento a consultas médicas para '
        'idosos em situação de isolamento social.',
    events: [
      OngEvent(
        id: 'e6',
        date: DateTime(2026, 8, 12),
        title: 'Roda de conversa',
        time: '15h - 17h',
      ),
    ],
    address: 'Rua Piauí, 220 - Centro, Londrina - PR',
    hours: 'Seg - Sex   13h - 18h',
  ),
  OngProfile(
    id: 'esporte_todos',
    name: 'Esporte para Todos',
    badgeAsset: 'assets/images/logos/esporte_todos_logo.jpg',
    rating: 4,
    category: 'Esporte',
    about:
        'Oferecemos turmas gratuitas de futebol, vôlei e atletismo para crianças e adolescentes '
        'de comunidades de baixa renda.',
    events: [
      OngEvent(
        id: 'e7',
        date: DateTime(2026, 8, 18),
        title: 'Torneio regional',
        time: '09h - 17h',
      ),
    ],
    address: 'Av. dos Esportes, 850 - Vila Casoni, Londrina - PR',
    hours: 'Ter - Sáb   14h - 19h',
  ),
  OngProfile(
    id: 'biblioteca_viva',
    name: 'Biblioteca Viva',
    badgeAsset: 'assets/images/logos/biblioteca_viva_logo.jpg',
    rating: 5,
    category: 'Educação',
    about:
        'Mantemos uma biblioteca comunitária gratuita e promovemos rodas de leitura para '
        'crianças e adultos da vizinhança.',
    events: [
      OngEvent(
        id: 'e8',
        date: DateTime(2026, 8, 22),
        title: 'Roda de leitura',
        time: '16h - 17h30',
      ),
    ],
    address: 'Rua das Letras, 77 - Jardim Bandeirantes, Londrina - PR',
    hours: 'Seg - Sáb   09h - 18h',
  ),
  OngProfile(
    id: 'abrigo_esperanca',
    name: 'Abrigo Esperança',
    badgeAsset: 'assets/images/logos/abrigo_esperanca_logo.jpg',
    rating: 4,
    category: 'Assistência Social',
    about:
        'Oferecemos refeições, pernoite seguro e encaminhamento social para pessoas em situação '
        'de rua em Londrina.',
    events: [
      OngEvent(
        id: 'e9',
        date: DateTime(2026, 8, 30),
        title: 'Campanha do agasalho',
        time: '08h - 18h',
      ),
    ],
    address: 'Rua da Esperança, 412 - Centro, Londrina - PR',
    hours: 'Todos os dias   18h - 07h',
  ),
  OngProfile(
    id: 'mar_limpo',
    name: 'Mar Limpo',
    badgeAsset: 'assets/images/logos/mar_limpo_logo.jpg',
    rating: 5,
    category: 'Meio Ambiente',
    about:
        'Organizamos mutirões mensais de limpeza de praias e ações de conscientização sobre o '
        'descarte correto de resíduos.',
    events: [
      OngEvent(
        id: 'e10',
        date: DateTime(2026, 9, 8),
        title: 'Mutirão de limpeza',
        time: '07h - 11h',
      ),
    ],
    address: 'Av. Beira-Mar, s/n - Praia do Farol',
    hours: 'Domingo   07h - 12h',
  ),
];

/// Busca um perfil de usuário (próprio ou de terceiro) pelo `id`.
UserProfile? findUserProfile(String id) {
  if (id == _ownUserProfile.id) return userProfile.value;
  for (final profile in thirdPartyUserProfiles) {
    if (profile.id == id) return profile;
  }
  return null;
}

/// Busca um perfil de ONG (próprio ou de terceiro) pelo `id`.
OngProfile? findOngProfile(String id) {
  if (id == _ownOngProfile.id) return ongProfile.value;
  for (final profile in thirdPartyOngProfiles) {
    if (profile.id == id) return profile;
  }
  return null;
}

/// Cria um novo evento no perfil da ONG logada.
void addOwnEvent(OngEvent event) {
  ongProfile.value = ongProfile.value.copyWith(
    events: [...ongProfile.value.events, event],
  );
}

/// Substitui o evento com [eventId] pelo [updated] no perfil da ONG logada.
void updateOwnEvent(String eventId, OngEvent updated) {
  ongProfile.value = ongProfile.value.copyWith(
    events: ongProfile.value.events
        .map((event) => event.id == eventId ? updated : event)
        .toList(),
  );
}

/// Remove o evento com [eventId] do perfil da ONG logada.
void removeOwnEvent(String eventId) {
  ongProfile.value = ongProfile.value.copyWith(
    events: ongProfile.value.events
        .where((event) => event.id != eventId)
        .toList(),
  );
}

/// Todos os perfis de ONG conhecidos pelo app (próprio + banco de terceiros).
List<OngProfile> get allOngProfiles => [
  ongProfile.value,
  ...thirdPartyOngProfiles,
];

/// Encontra a ONG (e o evento) com [eventId], procurando em [allOngProfiles].
({OngProfile ong, OngEvent event})? findEventById(String eventId) {
  for (final ong in allOngProfiles) {
    for (final event in ong.events) {
      if (event.id == eventId) return (ong: ong, event: event);
    }
  }
  return null;
}

/// Para de seguir a ONG com [ongId] (remove de `userProfile.followedOngIds`).
void unfollowOng(String ongId) {
  userProfile.value = userProfile.value.copyWith(
    followedOngIds: userProfile.value.followedOngIds
        .where((id) => id != ongId)
        .toList(),
  );
}

/// Cancela a inscrição do usuário no evento com [eventId].
void cancelEventRegistration(String eventId) {
  userProfile.value = userProfile.value.copyWith(
    joinedEventIds: userProfile.value.joinedEventIds
        .where((id) => id != eventId)
        .toList(),
  );
}

final ongProfileTabIndex = signal<int>(0);

const ongTotalReviews = 169;

final ongReviews = signal<List<Review>>(const [
  Review(authorName: 'José Roberto Souza', rating: 4.0, date: '01/12/2024'),
  Review(
    authorName: 'Camila Nascimento Alves',
    rating: 5.0,
    date: '01/12/2024',
  ),
  Review(
    authorName: 'Maria Eduarda Souza',
    rating: 5.0,
    date: '29/11/2024',
    comment:
        'Participar do evento da Vida Animal foi incrível! Ver o cuidado com os animais e ajudar a '
        'encontrar lares amorosos foi muito gratificante. A equipe é acolhedora e tudo foi super bem '
        'organizado. Quero muito participar novamente!',
  ),
  Review(authorName: 'João Pedro Santos', rating: 5.0, date: '28/11/2024'),
  Review(
    authorName: 'Carla Mendes',
    rating: 4.5,
    date: '25/11/2024',
    comment:
        'Já adotei dois gatinhos por aqui e o acompanhamento pós-adoção foi excelente. '
        'Recomendo muito o trabalho da equipe!',
  ),
  Review(authorName: 'Roberto Carvalho', rating: 5.0, date: '22/11/2024'),
  Review(authorName: 'Fernanda Lima', rating: 4.0, date: '20/11/2024'),
  Review(
    authorName: 'Paulo Henrique Costa',
    rating: 5.0,
    date: '18/11/2024',
    comment:
        'Ajudei na campanha de arrecadação de ração e fiquei impressionado com a organização '
        'e o cuidado de todos os voluntários.',
  ),
  Review(authorName: 'Beatriz Almeida', rating: 4.5, date: '15/11/2024'),
  Review(authorName: 'Lucas Ferreira', rating: 5.0, date: '12/11/2024'),
  Review(
    authorName: 'Sandra Oliveira',
    rating: 4.0,
    date: '10/11/2024',
    comment:
        'Atendimento atencioso e os animais resgatados estão sempre bem cuidados. '
        'Só achei que poderia ter mais eventos de adoção.',
  ),
  Review(authorName: 'Eduardo Martins', rating: 5.0, date: '07/11/2024'),
  Review(authorName: 'Patrícia Souza', rating: 5.0, date: '03/11/2024'),
  Review(
    authorName: 'Rafael Nogueira',
    rating: 4.5,
    date: '30/10/2024',
    comment:
        'Sou voluntário há 3 meses e o trabalho da ONG com os animais de rua é admirável. '
        'Equipe muito acolhedora com quem quer ajudar.',
  ),
  Review(authorName: 'Juliana Castro', rating: 5.0, date: '27/10/2024'),
]);
