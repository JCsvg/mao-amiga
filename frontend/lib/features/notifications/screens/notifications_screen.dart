import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/notification_item.dart';
import '../../home/home_controller.dart';
import '../../home/screens/post_detail_screen.dart';
import '../../settings/screens/settings_screen.dart';
import '../notifications_controller.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  void _openSettings(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const SettingsScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildScreen(context));
  }

  Widget _buildScreen(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Notificações',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
              IconButton(
                onPressed: () => _openSettings(context),
                icon: Icon(
                  Icons.settings_outlined,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SignalBuilder(
            builder: (context) {
              final items = notifications.value;
              return ListView.separated(
                itemCount: items.length,
                separatorBuilder: (context, _) =>
                    Divider(color: AppColors.border, height: 1),
                itemBuilder: (context, index) =>
                    _NotificationTile(item: items[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({required this.item});

  final NotificationItem item;

  void _onTap(BuildContext context) {
    final postId = item.postId;
    if (postId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tela ainda não implementada neste protótipo'),
        ),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PostDetailScreen(postsSignal: posts, postId: postId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildTile(context));
  }

  Widget _buildTile(BuildContext context) {
    return InkWell(
      onTap: () => _onTap(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (item.isUnread)
              const Padding(
                padding: EdgeInsets.only(top: 6, right: 6),
                child: CircleAvatar(
                  radius: 4,
                  backgroundColor: AppColors.accentOrangeDark,
                ),
              )
            else
              const SizedBox(width: 14),
            CircleAvatar(
              radius: 24,
              backgroundImage: AssetImage(item.avatarAsset),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: item.authorName,
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        TextSpan(
                          text: '  ${item.timeAgo}',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.title,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 15,
                    ),
                  ),
                  if (item.quote != null) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                        border: Border(
                          left: BorderSide(color: AppColors.border, width: 3),
                        ),
                      ),
                      child: Text(
                        item.quote!,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
