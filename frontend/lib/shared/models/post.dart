import 'comment.dart';

class Post {
  const Post({
    required this.id,
    required this.authorName,
    required this.authorAvatarAsset,
    required this.category,
    required this.timeAgo,
    required this.imageAsset,
    required this.caption,
    required this.likes,
    this.likedByMe = false,
    this.comments = const [],
  });

  final String id;
  final String authorName;
  final String authorAvatarAsset;
  final String category;
  final String timeAgo;
  final String imageAsset;
  final String caption;
  final int likes;
  final bool likedByMe;
  final List<Comment> comments;

  /// Total de comentários, incluindo respostas.
  int get commentCount =>
      comments.fold(0, (sum, comment) => sum + 1 + comment.replies.length);

  Post copyWith({int? likes, bool? likedByMe, List<Comment>? comments}) {
    return Post(
      id: id,
      authorName: authorName,
      authorAvatarAsset: authorAvatarAsset,
      category: category,
      timeAgo: timeAgo,
      imageAsset: imageAsset,
      caption: caption,
      likes: likes ?? this.likes,
      likedByMe: likedByMe ?? this.likedByMe,
      comments: comments ?? this.comments,
    );
  }
}
