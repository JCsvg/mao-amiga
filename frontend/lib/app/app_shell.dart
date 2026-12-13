import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../core/theme/app_colors.dart';
import '../core/widget/app_bottom_nav.dart';
import '../features/discover/screens/discover_screen.dart';
import '../features/home/screens/home_screen.dart';
import '../features/notifications/screens/notifications_screen.dart';
import '../features/profile/screens/ong_profile_screen.dart';
import '../features/profile/screens/user_profile_screen.dart';
import '../shared/models/app_user.dart';
import '../signals/features/auth_signals.dart';
import '../signals/features/nav_signals.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final _pageController = PageController();
  late final EffectCleanup _disposeEffect;

  @override
  void initState() {
    super.initState();
    // Mantém o PageView sincronizado com `bottomNavIndex` (ex.: toque na
    // bottom nav), animando o deslizamento em vez de saltar direto.
    _disposeEffect = effect(() {
      final index = bottomNavIndex.value;
      if (!_pageController.hasClients) return;
      final current = _pageController.page?.round();
      if (current != index) {
        _pageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _disposeEffect();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) {
        return Scaffold(
          backgroundColor: AppColors.surface,
          body: SafeArea(
            bottom: false,
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) => bottomNavIndex.value = index,
              children: const [
                HomeScreen(),
                DiscoverScreen(),
                NotificationsScreen(),
                _ProfileTab(),
              ],
            ),
          ),
          bottomNavigationBar: const SafeArea(
            top: false,
            child: AppBottomNav(),
          ),
        );
      },
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) {
        final role = currentUser.value?.role ?? AppRole.usuario;
        return role == AppRole.ong
            ? const OngProfileScreen()
            : const UserProfileScreen();
      },
    );
  }
}
