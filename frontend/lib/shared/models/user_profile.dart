class UserProfile {
  const UserProfile({
    required this.id,
    required this.name,
    this.avatarAsset,
    required this.rating,
    required this.bio,
    required this.interests,
    required this.recentHistory,
    this.fullHistory = const [],
    this.followedOngIds = const [],
    this.joinedEventIds = const [],
  });

  final String id;
  final String name;
  final String? avatarAsset;
  final int rating;
  final String bio;
  final List<String> interests;
  final List<String> recentHistory;

  /// Histórico completo de participações — usado pela tela "Histórico
  /// completo" (o perfil só mostra os mais recentes em [recentHistory]).
  final List<String> fullHistory;

  /// Ids de `OngProfile` que o usuário segue — usado por "Gerenciar inscrições".
  final List<String> followedOngIds;

  /// Ids de `OngEvent` em que o usuário se inscreveu — usado por "Gerenciar eventos".
  final List<String> joinedEventIds;

  UserProfile copyWith({
    String? name,
    String? avatarAsset,
    String? bio,
    List<String>? interests,
    List<String>? followedOngIds,
    List<String>? joinedEventIds,
  }) {
    return UserProfile(
      id: id,
      name: name ?? this.name,
      avatarAsset: avatarAsset ?? this.avatarAsset,
      rating: rating,
      bio: bio ?? this.bio,
      interests: interests ?? this.interests,
      recentHistory: recentHistory,
      fullHistory: fullHistory,
      followedOngIds: followedOngIds ?? this.followedOngIds,
      joinedEventIds: joinedEventIds ?? this.joinedEventIds,
    );
  }
}
