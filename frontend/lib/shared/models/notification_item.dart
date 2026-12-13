class NotificationItem {
  const NotificationItem({
    required this.authorName,
    required this.avatarAsset,
    required this.timeAgo,
    required this.title,
    this.quote,
    required this.isUnread,
    this.postId,
  });

  final String authorName;
  final String avatarAsset;
  final String timeAgo;
  final String title;
  final String? quote;
  final bool isUnread;

  /// Id do post (em `home_controller.posts`) referenciado por esta
  /// notificação, quando ela é sobre um post novo. `null` para os demais
  /// tipos de notificação (avaliação, sugestão, evento, etc.).
  final String? postId;
}
