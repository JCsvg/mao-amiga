import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/app_user.dart';
import '../../../shared/post_actions.dart';
import '../../../signals/features/auth_signals.dart';
import '../../profile/profile_controller.dart';
import '../home_controller.dart';

/// Galeria fixa de imagens mock para ilustrar um post — sem upload real
/// neste protótipo, só seleção entre assets já existentes no projeto.
const _availablePostImages = [
  'assets/images/posts/canil_post.png',
  'assets/images/posts/natal_campanha_post.png',
  'assets/images/posts/maos_plantam_post.jpg',
  'assets/images/posts/esporte_todos_post.jpg',
  'assets/images/posts/biblioteca_viva_post.jpg',
  'assets/images/posts/mar_limpo_post.jpg',
];

/// Card no topo do feed da Homepage que abre o formulário de criar post.
class CreatePostCard extends StatelessWidget {
  const CreatePostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildCard(context));
  }

  Widget _buildCard(BuildContext context) {
    final role = currentUser.value?.role ?? AppRole.usuario;
    final avatarAsset = role == AppRole.ong
        ? ongProfile.value.badgeAsset
        : userProfile.value.avatarAsset;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.border,
            backgroundImage: avatarAsset != null
                ? AssetImage(avatarAsset)
                : null,
            child: avatarAsset == null
                ? Icon(Icons.person, color: AppColors.textSecondary)
                : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: GestureDetector(
              onTap: () => _openComposer(context),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.border.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'O que você gostaria de compartilhar?',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: () => _openComposer(context),
            icon: Icon(
              Icons.add_photo_alternate_outlined,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  void _openComposer(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const _ComposerSheet(),
    );
  }
}

class _ComposerSheet extends StatefulWidget {
  const _ComposerSheet();

  @override
  State<_ComposerSheet> createState() => _ComposerSheetState();
}

class _ComposerSheetState extends State<_ComposerSheet> {
  final _captionController = TextEditingController();
  String? _selectedImage;

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  void _submit() {
    final caption = _captionController.text.trim();
    if (caption.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escreva algo para publicar.')),
      );
      return;
    }

    final role = currentUser.value?.role ?? AppRole.usuario;
    final isOng = role == AppRole.ong;

    createPost(
      posts,
      authorName: isOng ? ongProfile.value.name : userProfile.value.name,
      authorAvatarAsset: isOng
          ? (ongProfile.value.badgeAsset ?? '')
          : (userProfile.value.avatarAsset ?? ''),
      category: isOng ? ongProfile.value.category : 'Geral',
      caption: caption,
      imageAsset: _selectedImage ?? '',
    );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildSheet(context));
  }

  Widget _buildSheet(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Criar post',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _captionController,
              maxLines: 4,
              autofocus: true,
              style: TextStyle(color: AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: 'Compartilhe uma novidade...',
                hintStyle: TextStyle(color: AppColors.textSecondary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: AppColors.border),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Imagem (opcional)',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _availablePostImages.map((asset) {
                final isSelected = _selectedImage == asset;
                return GestureDetector(
                  onTap: () => setState(
                    () => _selectedImage = isSelected ? null : asset,
                  ),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          asset,
                          width: 72,
                          height: 72,
                          fit: BoxFit.cover,
                        ),
                      ),
                      if (isSelected)
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.accentOrangeDark.withValues(
                                alpha: 0.5,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.check_circle,
                              color: AppColors.textWhite,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.background,
                padding: const EdgeInsets.symmetric(vertical: 14),
                minimumSize: const Size.fromHeight(0),
              ),
              child: const Text(
                'Publicar',
                style: TextStyle(color: AppColors.textWhite),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
