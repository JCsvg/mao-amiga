import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';

import '../core/theme/app_theme.dart';
import '../features/splash/screens/splash_screen.dart';
import '../signals/features/theme_signals.dart';

class MaoAmigaApp extends StatelessWidget {
  const MaoAmigaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) {
        return MaterialApp(
          title: 'Mão Amiga',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
          builder: (context, child) => ColoredBox(
            color: Theme.of(context).scaffoldBackgroundColor,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: child,
              ),
            ),
          ),
          home: const SplashScreen(),
        );
      },
    );
  }
}
