import 'package:signals/signals.dart';
import '../../shared/services/auth_service.dart';
import '../../signals/features/auth_signals.dart';

class AuthController {
  AuthController({AuthService? authService})
      : _authService = authService ?? AuthService();

  final AuthService _authService;

  final email = signal<String>('');
  final password = signal<String>('');
  final isLoading = signal<bool>(false);
  final errorMessage = signal<String?>(null);

  Future<bool> login() async {
    errorMessage.value = null;
    isLoading.value = true;

    try {
      final user = await _authService.authenticate(email.value.trim(), password.value);

      if (user == null) {
        errorMessage.value = 'Email ou senha inválidos';
        return false;
      }

      currentUser.value = user;
      return true;
    } catch (_) {
      errorMessage.value = 'Não foi possível entrar. Tente novamente.';
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}

final authController = AuthController();
