import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../shared/post_actions.dart';
import '../home_controller.dart';
import '../widgets/comments_sheet.dart';
import '../widgets/create_post_card.dart';
import '../widgets/post_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) {
        return ListView.builder(
          padding: const EdgeInsets.only(top: 8),
          itemCount: posts.value.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) return const CreatePostCard();

            final post = posts.value[index - 1];
            return PostCard(
              post: post,
              onLikeTap: () => togglePostLike(posts, post.id),
              onCommentTap: () => showCommentsSheet(context, posts, post.id),
            );
          },
        );
      },
    );
  }
}
