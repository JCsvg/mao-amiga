import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../signals/features/theme_signals.dart';
import '../settings_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildScreen(context));
  }

  Widget _buildScreen(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
        title: Text(
          'Configurações',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          const _SectionLabel('Notificações'),
          SignalBuilder(
            builder: (context) => _SettingsSwitch(
              label: 'Novos posts de ONGs que sigo',
              value: notifyNewPosts.value,
              onChanged: (value) => notifyNewPosts.value = value,
            ),
          ),
          SignalBuilder(
            builder: (context) => _SettingsSwitch(
              label: 'Eventos próximos',
              value: notifyEvents.value,
              onChanged: (value) => notifyEvents.value = value,
            ),
          ),
          SignalBuilder(
            builder: (context) => _SettingsSwitch(
              label: 'Mensagens e avaliações',
              value: notifyMessages.value,
              onChanged: (value) => notifyMessages.value = value,
            ),
          ),
          Divider(color: AppColors.border, height: 24),
          const _SectionLabel('Aparência'),
          SignalBuilder(
            builder: (context) => _SettingsSwitch(
              label: 'Tema escuro',
              value: isDarkMode.value,
              onChanged: (value) => isDarkMode.value = value,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
        child: Text(
          text,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _SettingsSwitch extends StatelessWidget {
  const _SettingsSwitch({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) => SwitchListTile(
        title: Text(label, style: TextStyle(color: AppColors.textPrimary)),
        value: value,
        onChanged: onChanged,
        activeThumbColor: AppColors.accentOrangeDark,
      ),
    );
  }
}
