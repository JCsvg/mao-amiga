import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../signals/features/auth_signals.dart';
import '../../../shared/models/user_profile.dart';
import '../../../signals/features/nav_signals.dart';
import '../../auth/screens/login_screen.dart';
import '../profile_controller.dart';
import '../widgets/star_rating.dart';
import 'full_history_screen.dart';
import 'manage_events_screen.dart';
import 'manage_follows_screen.dart';

class UserProfileScreen extends StatefulWidget {
  /// Se [profile] for `null`, mostra o perfil do usuário logado (com edição/sair).
  /// Caso contrário, mostra o perfil de terceiro informado (sem edição/sair).
  const UserProfileScreen({super.key, this.profile});

  final UserProfile? profile;

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  bool _isEditing = false;
  late final _nameController = TextEditingController();
  late final _bioController = TextEditingController();
  late List<String> _draftInterests;

  bool get _isOwn => widget.profile == null;

  @override
  void initState() {
    super.initState();
    final profile = widget.profile ?? userProfile.value;
    _nameController.text = profile.name;
    _bioController.text = profile.bio;
    _draftInterests = [...profile.interests];
  }

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Tela ainda não implementada neste protótipo'),
      ),
    );
  }

  void _logout(BuildContext context) {
    currentUser.value = null;
    bottomNavIndex.value = 0;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  void _toggleEditing() {
    if (_isEditing) {
      userProfile.value = userProfile.value.copyWith(
        name: _nameController.text.trim().isEmpty
            ? userProfile.value.name
            : _nameController.text.trim(),
        bio: _bioController.text.trim(),
        interests: _draftInterests,
      );
    } else {
      final profile = userProfile.value;
      _nameController.text = profile.name;
      _bioController.text = profile.bio;
      _draftInterests = [...profile.interests];
    }
    setState(() => _isEditing = !_isEditing);
  }

  Future<void> _pickAvatar() async {
    final selected = await showDialog<String?>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Escolher foto'),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.of(
              context,
            ).pop('assets/images/avatars/maria_avatar.png'),
            child: const Text('Usar foto padrão'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.of(context).pop(null),
            child: const Text('Remover foto'),
          ),
        ],
      ),
    );

    userProfile.value = userProfile.value.copyWith(avatarAsset: selected);
  }

  Future<void> _addInterest() async {
    final controller = TextEditingController();
    final tag = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nova área de interesse'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: '#Exemplo'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(controller.text.trim()),
            child: const Text('Adicionar'),
          ),
        ],
      ),
    );

    if (tag != null && tag.isNotEmpty) {
      setState(() => _draftInterests = [..._draftInterests, tag]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildScreen(context));
  }

  Widget _buildScreen(BuildContext context) {
    final shownProfile = widget.profile ?? userProfile.value;
    final isEditing = _isOwn && _isEditing;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _isOwn ? 'Meu perfil' : shownProfile.name,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDark,
              ),
            ),
            if (_isOwn)
              IconButton(
                onPressed: _toggleEditing,
                icon: Icon(
                  isEditing ? Icons.close : Icons.edit_outlined,
                  color: AppColors.textPrimary,
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: isEditing ? _pickAvatar : null,
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: AppColors.border,
                    backgroundImage: shownProfile.avatarAsset != null
                        ? AssetImage(shownProfile.avatarAsset!)
                        : null,
                    child: shownProfile.avatarAsset == null
                        ? Icon(
                            Icons.person,
                            size: 36,
                            color: AppColors.textSecondary,
                          )
                        : null,
                  ),
                  if (isEditing)
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: CircleAvatar(
                        radius: 12,
                        backgroundColor: AppColors.accentOrangeDark,
                        child: const Icon(
                          Icons.edit,
                          size: 14,
                          color: AppColors.textWhite,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  isEditing
                      ? TextField(
                          controller: _nameController,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                          decoration: const InputDecoration(isDense: true),
                        )
                      : Text(
                          shownProfile.name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                  const SizedBox(height: 4),
                  StarRating(rating: shownProfile.rating),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const _SectionLabel('Um pouco sobre mim'),
        const SizedBox(height: 8),
        isEditing
            ? TextField(
                controller: _bioController,
                maxLines: 4,
                style: TextStyle(color: AppColors.textPrimary, fontSize: 15),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: AppColors.border),
                  ),
                ),
              )
            : Text(
                shownProfile.bio,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
        const SizedBox(height: 20),
        const _SectionLabel('Minhas áreas de interesse'),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ...(isEditing ? _draftInterests : shownProfile.interests).map(
              (tag) => Chip(
                label: Text(
                  tag,
                  style: const TextStyle(color: AppColors.textWhite),
                ),
                backgroundColor: AppColors.background,
                side: BorderSide.none,
                onDeleted: isEditing
                    ? () => setState(
                        () => _draftInterests = _draftInterests
                            .where((interest) => interest != tag)
                            .toList(),
                      )
                    : null,
                deleteIconColor: AppColors.textWhite,
              ),
            ),
            if (isEditing)
              ActionChip(
                label: const Icon(
                  Icons.add,
                  size: 18,
                  color: AppColors.textWhite,
                ),
                backgroundColor: AppColors.accentOrangeDark,
                onPressed: _addInterest,
              ),
          ],
        ),
        const SizedBox(height: 20),
        const _SectionLabel('Histórico recente'),
        const SizedBox(height: 8),
        ...shownProfile.recentHistory.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('•  ', style: TextStyle(color: AppColors.textPrimary)),
                Expanded(
                  child: Text(
                    item,
                    style: TextStyle(color: AppColors.textPrimary),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_isOwn && !isEditing) ...[
          const SizedBox(height: 24),
          _MenuItem(
            icon: Icons.list_alt_rounded,
            label: 'Histórico completo',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const FullHistoryScreen()),
            ),
          ),
          _MenuItem(
            icon: Icons.group_add_outlined,
            label: 'Gerenciar inscrições',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ManageFollowsScreen()),
            ),
          ),
          _MenuItem(
            icon: Icons.calendar_today_outlined,
            label: 'Gerenciar eventos',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ManageEventsScreen()),
            ),
          ),
          _MenuItem(
            icon: Icons.error_outline_rounded,
            label: 'Reportar erros',
            onTap: () => _showComingSoon(context),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => _logout(context),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                'Sair',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 15),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) => Text(
        text,
        style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) => InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              Icon(icon, color: AppColors.textPrimary, size: 22),
              const SizedBox(width: 12),
              Text(
                label,
                style: TextStyle(color: AppColors.textPrimary, fontSize: 15),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
