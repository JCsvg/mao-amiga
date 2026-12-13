import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/post.dart';
import '../../../shared/post_actions.dart';
import '../widgets/comments_sheet.dart';
import '../widgets/post_card.dart';

class PostDetailScreen extends StatelessWidget {
  const PostDetailScreen({
    super.key,
    required this.postsSignal,
    required this.postId,
  });

  final Signal<List<Post>> postsSignal;
  final String postId;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildScreen(context));
  }

  Widget _buildScreen(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
        title: Text(
          'Post',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: CommentsThread(
          postsSignal: postsSignal,
          postId: postId,
          header: SignalBuilder(
            builder: (context) {
              final post = postsSignal.value.firstWhere(
                (post) => post.id == postId,
              );
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PostCard(
                    post: post,
                    onLikeTap: () => togglePostLike(postsSignal, postId),
                    onCommentTap: () {},
                  ),
                  Divider(color: AppColors.border),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Text(
                      'Comentários',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
