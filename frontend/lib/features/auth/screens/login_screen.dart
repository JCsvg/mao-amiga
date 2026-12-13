import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_topography.dart';
import '../../../core/widget/app_button.dart';
import '../../../core/widget/app_input.dart';
import '../../../app/app_shell.dart';
import '../../../signals/features/nav_signals.dart';
import '../auth_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  Future<void> _handleLogin(BuildContext context) async {
    final success = await authController.login();
    if (!context.mounted) return;

    if (success) {
      bottomNavIndex.value = 0;
      Navigator.of(context)
          .pushReplacement(MaterialPageRoute(builder: (_) => const AppShell()));
      return;
    }

    final message = authController.errorMessage.value ?? 'Erro ao entrar';
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xff40573f), Color(0xff192f29)],
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 468),
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 24),
                    _Logo(),
                    const SizedBox(height: 24),
                    const Text(
                      'Conectando você a quem precisa de uma mãozinha',
                      textAlign: TextAlign.center,
                      style: AppTypography.subtitle,
                    ),
                    const SizedBox(height: 32),
                    const Text(
                      'Acessar minha conta',
                      textAlign: TextAlign.center,
                      style: AppTypography.heading,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Use seu e-mail e sua senha',
                      textAlign: TextAlign.center,
                      style: AppTypography.body,
                    ),
                    const SizedBox(height: 24),
                    AppInput(
                      hint: 'E-mail',
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (value) => authController.email.value = value,
                    ),
                    const SizedBox(height: 16),
                    AppInput(
                      hint: 'Senha',
                      obscureText: true,
                      onChanged: (value) =>
                          authController.password.value = value,
                    ),
                    const SizedBox(height: 24),
                    SignalBuilder(
                      builder: (context) {
                        return AppButton(
                          label: 'Entrar',
                          isLoading: authController.isLoading.value,
                          onPressed: () => _handleLogin(context),
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset('assets/images/logo_clouds.png', width: 220),
    );
  }
}
