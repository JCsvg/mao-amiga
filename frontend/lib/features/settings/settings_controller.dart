import 'package:signals/signals.dart';

/// Preferências de notificação (mock — não disparam notificações reais
/// neste protótipo, só representam a opção visualmente).
final notifyNewPosts = signal<bool>(true);
final notifyEvents = signal<bool>(true);
final notifyMessages = signal<bool>(false);
