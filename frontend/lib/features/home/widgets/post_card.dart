import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/post.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.post,
    required this.onLikeTap,
    required this.onCommentTap,
    this.onDelete,
  });

  final Post post;
  final VoidCallback onLikeTap;
  final VoidCallback onCommentTap;

  /// Quando informado, mostra a opção "Excluir" no menu "..." do post
  /// (usado na aba "Posts" do próprio perfil de ONG).
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildCard(context));
  }

  Widget _buildCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage(post.authorAvatarAsset),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.authorName,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      post.timeAgo,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              if (onDelete != null)
                PopupMenuButton<String>(
                  icon: Icon(Icons.more_horiz, color: AppColors.textPrimary),
                  onSelected: (_) => onDelete!(),
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'excluir',
                      child: Text('Excluir'),
                    ),
                  ],
                )
              else
                Icon(Icons.more_horiz, color: AppColors.textPrimary),
            ],
          ),
          if (post.imageAsset.isNotEmpty) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(post.imageAsset, fit: BoxFit.cover),
            ),
          ],
          const SizedBox(height: 12),
          Text(
            post.caption,
            style: TextStyle(color: AppColors.textPrimary, fontSize: 15),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              GestureDetector(
                onTap: onLikeTap,
                child: Icon(
                  post.likedByMe ? Icons.favorite : Icons.favorite_border,
                  color: post.likedByMe
                      ? AppColors.accentOrange
                      : AppColors.textPrimary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                '${post.likes}',
                style: TextStyle(color: AppColors.textPrimary),
              ),
              const SizedBox(width: 20),
              GestureDetector(
                onTap: onCommentTap,
                child: Icon(
                  Icons.chat_bubble_outline,
                  color: AppColors.textPrimary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                '${post.commentCount}',
                style: TextStyle(color: AppColors.textPrimary),
              ),
            ],
          ),
          Divider(color: AppColors.border, height: 24),
        ],
      ),
    );
  }
}
