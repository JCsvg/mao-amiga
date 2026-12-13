import 'package:signals/signals.dart';
import '../../shared/models/notification_item.dart';

final notifications = signal<List<NotificationItem>>(const [
  NotificationItem(
    authorName: 'Vida Animal - ONG',
    avatarAsset: 'assets/images/logos/vida_animal_logo.png',
    timeAgo: 'Há 5 mins',
    title: 'Confira o novo post de Vida Animal...',
    quote: 'Mais um canil pronto para abrigar nossos cãezinhos.',
    isUnread: true,
    postId: '1',
  ),
  NotificationItem(
    authorName: 'Paróquia Santo Antônio',
    avatarAsset: 'assets/images/logos/paroquia_logo.png',
    timeAgo: 'Há 2 hrs',
    title: 'Confira o novo post de Paróquia Sa...',
    quote: 'Muito obrigado a todos pela participação na distribuição de m...',
    isUnread: true,
    postId: '2',
  ),
  NotificationItem(
    authorName: 'Vida Animal - ONG',
    avatarAsset: 'assets/images/logos/vida_animal_logo.png',
    timeAgo: '1 dia atrás',
    title: 'Te avaliou!',
    isUnread: false,
  ),
  NotificationItem(
    authorName: 'Programa Amor Pet',
    avatarAsset: 'assets/images/logos/amor_pet_logo.png',
    timeAgo: '1 dia atrás',
    title: 'Talvez você goste.',
    isUnread: false,
  ),
  NotificationItem(
    authorName: 'Paróquia Santo Antônio',
    avatarAsset: 'assets/images/logos/paroquia_logo.png',
    timeAgo: '3 dias atrás',
    title: 'Acabou de marcar um novo evento!',
    isUnread: false,
  ),
]);
