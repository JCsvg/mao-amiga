import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../theme/app_colors.dart';
import '../../features/profile/profile_controller.dart';
import '../../shared/models/app_user.dart';
import '../../signals/features/auth_signals.dart';
import '../../signals/features/nav_signals.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) {
        final activeIndex = bottomNavIndex.value;
        final role = currentUser.value?.role ?? AppRole.usuario;
        final avatarAsset = role == AppRole.ong
            ? ongProfile.value.badgeAsset
            : userProfile.value.avatarAsset;

        return Container(
          color: AppColors.accentOrange,
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _NavIcon(
                outlinedIcon: Icons.home_outlined,
                filledIcon: Icons.home_rounded,
                isActive: activeIndex == 0,
                onTap: () => bottomNavIndex.value = 0,
              ),
              _NavIcon(
                outlinedIcon: Icons.explore_outlined,
                filledIcon: Icons.explore,
                isActive: activeIndex == 1,
                onTap: () => bottomNavIndex.value = 1,
              ),
              _NavIcon(
                outlinedIcon: Icons.notifications_outlined,
                filledIcon: Icons.notifications_rounded,
                isActive: activeIndex == 2,
                onTap: () => bottomNavIndex.value = 2,
              ),
              GestureDetector(
                onTap: () => bottomNavIndex.value = 3,
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: AppColors.primaryDark,
                  backgroundImage: avatarAsset != null
                      ? AssetImage(avatarAsset)
                      : null,
                  child: avatarAsset == null
                      ? const Icon(
                          Icons.person,
                          size: 18,
                          color: AppColors.textWhite,
                        )
                      : null,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _NavIcon extends StatelessWidget {
  const _NavIcon({
    required this.outlinedIcon,
    required this.filledIcon,
    required this.isActive,
    required this.onTap,
  });

  final IconData outlinedIcon;
  final IconData filledIcon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(
        isActive ? filledIcon : outlinedIcon,
        color: isActive
            ? AppColors.textWhite
            : AppColors.textWhite.withValues(alpha: 0.7),
      ),
    );
  }
}
