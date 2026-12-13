import 'package:flutter/material.dart';
import '../../signals/features/theme_signals.dart';

/// Paleta do app. As cores de marca (`background`, `primaryDark`,
/// `accentOrange*`, `textWhite`, `textMuted`) são fixas — usadas no Login e
/// como destaque (bottom nav, botões), independente do tema. As cores de
/// "superfície" (fundo de tela, texto principal/secundário, borda) reagem ao
/// `isDarkMode` para as telas pós-login; a paleta escura usa tons neutros e
/// de bom contraste (sem preto/branco puro), mantendo a proposta de uma
/// interface confortável para idosos.
class AppColors {
  AppColors._();

  static const background = Color(0xFF545E45);
  static const primaryDark = Color(0xFF1F2D16);
  static const accentOrange = Color(0xFFBE6731);
  static const accentOrangeDark = Color(0xFF8D2B00);
  static const textWhite = Colors.white;
  static const textMuted = Color(0xFFC8CDB8);

  // Paleta clara (padrão).
  static const _surfaceLight = Color(0xFFF9F1EC);
  static const _surfaceElevatedLight = Colors.white;
  static const _textPrimaryLight = Color(0xFF2B2B2B);
  static const _textSecondaryLight = Color(0xFF8A8A8A);
  static const _borderLight = Color(0xFFE0E0E0);

  // Paleta escura — tons neutros derivados do verde-oliva da marca, sem
  // preto/branco puro (mantém contraste confortável para leitura).
  static const _surfaceDark = Color(0xFF22271D);
  static const _surfaceElevatedDark = Color(0xFF2E3526);
  static const _textPrimaryDark = Color(0xFFF1EDE6);
  static const _textSecondaryDark = Color(0xFFB7BBA8);
  static const _borderDark = Color(0xFF44492F);

  /// Borda do campo de senha/email no Login (sempre clara, fundo de marca fixo).
  static const inputBorder = _borderLight;

  static Color get surface => isDarkMode.value ? _surfaceDark : _surfaceLight;
  static Color get surfaceElevated =>
      isDarkMode.value ? _surfaceElevatedDark : _surfaceElevatedLight;
  static Color get textPrimary =>
      isDarkMode.value ? _textPrimaryDark : _textPrimaryLight;
  static Color get textSecondary =>
      isDarkMode.value ? _textSecondaryDark : _textSecondaryLight;
  static Color get border => isDarkMode.value ? _borderDark : _borderLight;
}
