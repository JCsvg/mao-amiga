import 'package:signals/signals.dart';
import 'models/comment.dart';
import 'models/post.dart';

/// Alterna o "curtir" do post com [postId] dentro de [postsSignal] (toggle).
void togglePostLike(Signal<List<Post>> postsSignal, String postId) {
  postsSignal.value = postsSignal.value.map((post) {
    if (post.id != postId) return post;
    final likedByMe = !post.likedByMe;
    return post.copyWith(
      likedByMe: likedByMe,
      likes: post.likes + (likedByMe ? 1 : -1),
    );
  }).toList();
}

/// Adiciona um comentário (ou resposta, se [replyToCommentId] for informado)
/// ao post com [postId] dentro de [postsSignal].
void addPostComment(
  Signal<List<Post>> postsSignal,
  String postId, {
  required String authorName,
  String? authorAvatarAsset,
  required String text,
  String? replyToCommentId,
}) {
  final newComment = Comment(
    id: '${DateTime.now().microsecondsSinceEpoch}',
    authorName: authorName,
    authorAvatarAsset: authorAvatarAsset,
    text: text,
  );

  postsSignal.value = postsSignal.value.map((post) {
    if (post.id != postId) return post;

    if (replyToCommentId == null) {
      return post.copyWith(comments: [...post.comments, newComment]);
    }

    final updatedComments = post.comments.map((comment) {
      if (comment.id != replyToCommentId) return comment;
      return comment.copyWith(replies: [...comment.replies, newComment]);
    }).toList();

    return post.copyWith(comments: updatedComments);
  }).toList();
}

/// Remove o post com [postId] de [postsSignal] (exclusão pela própria ONG).
void removePost(Signal<List<Post>> postsSignal, String postId) {
  postsSignal.value = postsSignal.value
      .where((post) => post.id != postId)
      .toList();
}

/// Cria um novo post e o insere no topo de [postsSignal].
void createPost(
  Signal<List<Post>> postsSignal, {
  required String authorName,
  required String authorAvatarAsset,
  required String category,
  required String caption,
  String imageAsset = '',
}) {
  final newPost = Post(
    id: '${DateTime.now().microsecondsSinceEpoch}',
    authorName: authorName,
    authorAvatarAsset: authorAvatarAsset,
    category: category,
    timeAgo: 'Agora mesmo',
    imageAsset: imageAsset,
    caption: caption,
    likes: 0,
  );

  postsSignal.value = [newPost, ...postsSignal.value];
}
