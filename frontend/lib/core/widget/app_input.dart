import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppInput extends StatelessWidget {
  const AppInput({
    super.key,
    required this.hint,
    required this.onChanged,
    this.obscureText = false,
    this.keyboardType,
  });

  final String hint;
  final ValueChanged<String> onChanged;
  final bool obscureText;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: const TextStyle(color: AppColors.textWhite),
      cursorColor: AppColors.textWhite,
      decoration: InputDecoration(
        labelText: hint,
        labelStyle: const TextStyle(color: AppColors.textWhite),
        filled: true,
        fillColor: const Color(0x18ffffff),
        prefixIcon: Icon(
          obscureText ? Icons.lock_outline : Icons.mail_outline,
          color: AppColors.textWhite,
        ),
        hintStyle: const TextStyle(color: AppColors.inputBorder),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        enabledBorder: null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.inputBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.textWhite, width: 1.5),
        ),
      ),
    );
  }
}
