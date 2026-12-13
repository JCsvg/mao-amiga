import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/ong_profile.dart';
import '../profile_controller.dart';
import 'ong_profile_screen.dart';

class ManageFollowsScreen extends StatelessWidget {
  const ManageFollowsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildScreen(context));
  }

  Widget _buildScreen(BuildContext context) {
    final followedOngs = userProfile.value.followedOngIds
        .map(findOngProfile)
        .whereType<OngProfile>()
        .toList();

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
        title: Text(
          'Gerenciar inscrições',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: followedOngs.isEmpty
          ? Center(
              child: Text(
                'Você ainda não segue nenhuma ONG.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: followedOngs.length,
              separatorBuilder: (context, _) =>
                  Divider(color: AppColors.border, height: 1),
              itemBuilder: (context, index) {
                final ong = followedOngs[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: AppColors.border,
                        backgroundImage: ong.badgeAsset != null
                            ? AssetImage(ong.badgeAsset!)
                            : null,
                        child: ong.badgeAsset == null
                            ? Icon(
                                Icons.volunteer_activism,
                                color: AppColors.textSecondary,
                              )
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          ong.name,
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => OngProfileScreen(profile: ong),
                          ),
                        ),
                        child: const Text('Ver perfil'),
                      ),
                      TextButton(
                        onPressed: () => unfollowOng(ong.id),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.accentOrangeDark,
                        ),
                        child: const Text('Deixar de seguir'),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
