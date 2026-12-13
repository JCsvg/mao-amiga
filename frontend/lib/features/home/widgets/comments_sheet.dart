import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/comment.dart';
import '../../../shared/models/post.dart';
import '../../../shared/post_actions.dart';
import '../../../signals/features/auth_signals.dart';

void showCommentsSheet(
  BuildContext context,
  Signal<List<Post>> postsSignal,
  String postId,
) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) =>
        _CommentsSheet(postsSignal: postsSignal, postId: postId),
  );
}

class _CommentsSheet extends StatelessWidget {
  const _CommentsSheet({required this.postsSignal, required this.postId});

  final Signal<List<Post>> postsSignal;
  final String postId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.75,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: SignalBuilder(
                builder: (context) => Text(
                  'Comentários',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),
            SignalBuilder(
              builder: (context) => Divider(color: AppColors.border, height: 1),
            ),
            Expanded(
              child: CommentsThread(postsSignal: postsSignal, postId: postId),
            ),
          ],
        ),
      ),
    );
  }
}

/// Lista de comentários (com resposta) + campo para adicionar um novo
/// comentário/resposta. Usado tanto pelo modal de comentários (feed) quanto
/// pela página de post individual (a partir de uma notificação).
class CommentsThread extends StatefulWidget {
  const CommentsThread({
    super.key,
    required this.postsSignal,
    required this.postId,
    this.header,
  });

  final Signal<List<Post>> postsSignal;
  final String postId;

  /// Conteúdo opcional mostrado antes da lista de comentários (ex.: o post
  /// inteiro, na página de post individual).
  final Widget? header;

  @override
  State<CommentsThread> createState() => _CommentsThreadState();
}

class _CommentsThreadState extends State<CommentsThread> {
  final _controller = TextEditingController();
  String? _replyToCommentId;
  String? _replyToAuthorName;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startReply(Comment comment) {
    setState(() {
      _replyToCommentId = comment.id;
      _replyToAuthorName = comment.authorName;
    });
  }

  void _cancelReply() {
    setState(() {
      _replyToCommentId = null;
      _replyToAuthorName = null;
    });
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    addPostComment(
      widget.postsSignal,
      widget.postId,
      authorName: currentUser.value?.name ?? 'Você',
      text: text,
      replyToCommentId: _replyToCommentId,
    );

    _controller.clear();
    _cancelReply();
  }

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildThread(context));
  }

  Widget _buildThread(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SignalBuilder(
            builder: (context) {
              final post = widget.postsSignal.value.firstWhere(
                (post) => post.id == widget.postId,
              );

              return ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                children: [
                  if (widget.header != null) widget.header!,
                  if (post.comments.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Center(
                        child: Text(
                          'Nenhum comentário ainda. Seja o primeiro!',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ),
                    )
                  else
                    ...post.comments.map(
                      (comment) => CommentTile(
                        comment: comment,
                        onReply: () => _startReply(comment),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
        if (_replyToCommentId != null)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: AppColors.border.withValues(alpha: 0.4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Respondendo a $_replyToAuthorName',
                    style: TextStyle(color: AppColors.textPrimary),
                  ),
                ),
                GestureDetector(
                  onTap: _cancelReply,
                  child: Icon(
                    Icons.close,
                    size: 18,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: TextStyle(color: AppColors.textPrimary),
                    decoration: InputDecoration(
                      hintText: _replyToCommentId == null
                          ? 'Adicionar comentário...'
                          : 'Responder a $_replyToAuthorName...',
                      filled: true,
                      fillColor: AppColors.background.withValues(alpha: 0.08),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onSubmitted: (_) => _submit(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _submit,
                  icon: const Icon(
                    Icons.send_rounded,
                    color: AppColors.background,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class CommentTile extends StatelessWidget {
  const CommentTile({
    super.key,
    required this.comment,
    required this.onReply,
    this.isReply = false,
  });

  final Comment comment;
  final VoidCallback onReply;
  final bool isReply;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildTile(context));
  }

  Widget _buildTile(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: isReply ? 40 : 0,
        bottom: 12,
        top: isReply ? 8 : 0,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: isReply ? 14 : 18,
            backgroundColor: AppColors.border,
            backgroundImage: comment.authorAvatarAsset != null
                ? AssetImage(comment.authorAvatarAsset!)
                : null,
            child: comment.authorAvatarAsset == null
                ? Icon(
                    Icons.person,
                    size: isReply ? 14 : 18,
                    color: AppColors.textSecondary,
                  )
                : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  comment.authorName,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  comment.text,
                  style: TextStyle(color: AppColors.textPrimary, fontSize: 14),
                ),
                if (!isReply)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: GestureDetector(
                      onTap: onReply,
                      child: Text(
                        'Responder',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ...comment.replies.map(
                  (reply) => CommentTile(
                    comment: reply,
                    onReply: onReply,
                    isReply: true,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
