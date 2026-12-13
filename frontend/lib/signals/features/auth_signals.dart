import 'package:signals/signals.dart';
import '../../shared/models/app_user.dart';

final currentUser = signal<AppUser?>(null);

final isLoggedIn = computed(() => currentUser.value != null);
