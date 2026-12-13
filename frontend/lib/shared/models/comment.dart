class Comment {
  const Comment({
    required this.id,
    required this.authorName,
    this.authorAvatarAsset,
    required this.text,
    this.replies = const [],
  });

  final String id;
  final String authorName;
  final String? authorAvatarAsset;
  final String text;
  final List<Comment> replies;

  Comment copyWith({List<Comment>? replies}) {
    return Comment(
      id: id,
      authorName: authorName,
      authorAvatarAsset: authorAvatarAsset,
      text: text,
      replies: replies ?? this.replies,
    );
  }
}
