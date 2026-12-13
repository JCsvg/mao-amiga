class OngEvent {
  const OngEvent({
    required this.id,
    required this.date,
    required this.title,
    required this.time,
    this.location = '',
    this.description = '',
    this.imageAssets = const [],
    this.attendees = const [],
  });

  final String id;
  final DateTime date;
  final String title;
  final String time;
  final String location;
  final String description;
  final List<String> imageAssets;

  /// Nomes dos inscritos — só visível para a própria ONG.
  final List<String> attendees;

  static const _monthAbbreviations = [
    'JAN',
    'FEV',
    'MAR',
    'ABR',
    'MAI',
    'JUN',
    'JUL',
    'AGO',
    'SET',
    'OUT',
    'NOV',
    'DEZ',
  ];

  String get day => date.day.toString().padLeft(2, '0');
  String get monthAbbreviation => _monthAbbreviations[date.month - 1];

  OngEvent copyWith({
    DateTime? date,
    String? title,
    String? time,
    String? location,
    String? description,
    List<String>? imageAssets,
    List<String>? attendees,
  }) {
    return OngEvent(
      id: id,
      date: date ?? this.date,
      title: title ?? this.title,
      time: time ?? this.time,
      location: location ?? this.location,
      description: description ?? this.description,
      imageAssets: imageAssets ?? this.imageAssets,
      attendees: attendees ?? this.attendees,
    );
  }
}

class OngProfile {
  const OngProfile({
    required this.id,
    required this.name,
    this.coverAsset,
    this.badgeAsset,
    required this.rating,
    required this.category,
    required this.about,
    required this.events,
    required this.address,
    required this.hours,
    this.phone,
    this.email,
    this.pixKey,
  });

  final String id;
  final String name;
  final String? coverAsset;
  final String? badgeAsset;
  final int rating;
  final String category;
  final String about;
  final List<OngEvent> events;
  final String address;
  final String hours;

  /// Meios de contato e Pix — opcionais, hoje só preenchidos no próprio
  /// perfil (item "descrição extra" da tarefa de polimento do perfil ONG).
  final String? phone;
  final String? email;
  final String? pixKey;

  OngProfile copyWith({List<OngEvent>? events}) {
    return OngProfile(
      id: id,
      name: name,
      coverAsset: coverAsset,
      badgeAsset: badgeAsset,
      rating: rating,
      category: category,
      about: about,
      events: events ?? this.events,
      address: address,
      hours: hours,
      phone: phone,
      email: email,
      pixKey: pixKey,
    );
  }
}
