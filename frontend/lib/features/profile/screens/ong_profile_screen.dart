import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/ong_profile.dart';
import '../../../shared/models/post.dart';
import '../../../shared/models/review.dart';
import '../../../shared/post_actions.dart';
import '../../auth/screens/login_screen.dart';
import '../../home/home_controller.dart';
import '../../home/widgets/comments_sheet.dart';
import '../../home/widgets/post_card.dart';
import '../../../signals/features/auth_signals.dart';
import '../../../signals/features/nav_signals.dart';
import '../profile_controller.dart';
import '../widgets/star_rating.dart';
import 'event_detail_screen.dart';
import 'event_form_screen.dart';

class OngProfileScreen extends StatelessWidget {
  /// Se [profile] for `null`, mostra o perfil da ONG logada.
  /// Caso contrário, mostra o perfil de terceiro informado.
  const OngProfileScreen({super.key, this.profile});

  final OngProfile? profile;

  void _logout(BuildContext context) {
    currentUser.value = null;
    bottomNavIndex.value = 0;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildScreen(context));
  }

  Widget _buildScreen(BuildContext context) {
    final isOwn = this.profile == null;
    final profile = this.profile ?? ongProfile.value;

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _Cover(profile: profile, isOwn: isOwn),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                profile.name,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              StarRating(rating: profile.rating),
              const SizedBox(height: 20),
              const _SectionLabel('Quem somos?'),
              const SizedBox(height: 8),
              Text(
                profile.about,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),
              const _SectionLabel('Eventos próximos'),
              const SizedBox(height: 12),
              SizedBox(
                height: 84,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: profile.events.length + (isOwn ? 1 : 0),
                  separatorBuilder: (context, _) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    if (isOwn && index == 0) {
                      return _CreateEventCard(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const EventFormScreen(),
                          ),
                        ),
                      );
                    }
                    final event = profile.events[index - (isOwn ? 1 : 0)];
                    return _EventCard(
                      event: event,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => EventDetailScreen(
                            profile: profile,
                            eventId: event.id,
                            isOwn: isOwn,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              const _ProfileTabs(),
              const SizedBox(height: 16),
              SignalBuilder(
                builder: (context) {
                  switch (ongProfileTabIndex.value) {
                    case 2:
                      return const _ReviewsTab();
                    case 1:
                      return _PostsTab(profile: profile, isOwn: isOwn);
                    default:
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _SectionLabel(
                            'Localização e horário de funcionamento',
                          ),
                          const SizedBox(height: 12),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                color: AppColors.textPrimary,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  profile.address,
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                Icons.access_time_rounded,
                                color: AppColors.textPrimary,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                profile.hours,
                                style: TextStyle(color: AppColors.textPrimary),
                              ),
                            ],
                          ),
                          if (profile.address.isNotEmpty) ...[
                            const SizedBox(height: 16),
                            _MapPlaceholder(address: profile.address),
                          ],
                          if (profile.phone != null ||
                              profile.email != null) ...[
                            const SizedBox(height: 20),
                            const _SectionLabel('Contato'),
                            const SizedBox(height: 10),
                            if (profile.phone != null)
                              _ContactRow(
                                icon: Icons.phone_outlined,
                                text: profile.phone!,
                              ),
                            if (profile.email != null)
                              _ContactRow(
                                icon: Icons.email_outlined,
                                text: profile.email!,
                              ),
                          ],
                          if (profile.pixKey != null) ...[
                            const SizedBox(height: 20),
                            const _SectionLabel('Pix'),
                            const SizedBox(height: 10),
                            _PixKeyBox(pixKey: profile.pixKey!),
                          ],
                        ],
                      );
                  }
                },
              ),
              if (isOwn) ...[
                const SizedBox(height: 24),
                GestureDetector(
                  onTap: () => _logout(context),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      'Sair',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Cover extends StatelessWidget {
  const _Cover({required this.profile, required this.isOwn});

  final OngProfile profile;
  final bool isOwn;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildCover(context));
  }

  Widget _buildCover(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        profile.coverAsset != null
            ? Image.asset(
                profile.coverAsset!,
                width: double.infinity,
                height: 190,
                fit: BoxFit.cover,
              )
            : Container(
                width: double.infinity,
                height: 190,
                color: AppColors.background,
              ),
        Positioned(
          left: 16,
          bottom: -36,
          child: CircleAvatar(
            radius: 40,
            backgroundColor: AppColors.surface,
            child: CircleAvatar(
              radius: 36,
              backgroundColor: AppColors.border,
              backgroundImage: profile.badgeAsset != null
                  ? AssetImage(profile.badgeAsset!)
                  : null,
              child: profile.badgeAsset == null
                  ? Icon(
                      Icons.volunteer_activism,
                      size: 32,
                      color: AppColors.textSecondary,
                    )
                  : null,
            ),
          ),
        ),
        if (!isOwn)
          Positioned(
            right: 16,
            bottom: 16,
            child: Row(
              children: [
                _ActionButton(label: 'Seguir', onTap: () {}),
                const SizedBox(width: 8),
                _ActionButton(label: 'Avaliar', onTap: () {}),
              ],
            ),
          ),
        const SizedBox(height: 36, width: double.infinity),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) => ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          elevation: 0,
        ),
        child: Text(label, style: const TextStyle(color: AppColors.textWhite)),
      ),
    );
  }
}

class _MapPlaceholder extends StatelessWidget {
  const _MapPlaceholder({required this.address});

  final String address;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) => ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            Image.asset(
              'assets/images/profile/londrina_map.png',
              height: 130,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                color: Colors.black.withValues(alpha: 0.55),
                child: Text(
                  'Mapa ilustrativo — $address',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          children: [
            Icon(icon, color: AppColors.textPrimary, size: 20),
            const SizedBox(width: 8),
            Text(text, style: TextStyle(color: AppColors.textPrimary)),
          ],
        ),
      ),
    );
  }
}

class _PixKeyBox extends StatelessWidget {
  const _PixKeyBox({required this.pixKey});

  final String pixKey;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.border.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(Icons.pix, color: AppColors.textPrimary, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                pixKey,
                style: TextStyle(color: AppColors.textPrimary),
              ),
            ),
            IconButton(
              onPressed: () => Clipboard.setData(ClipboardData(text: pixKey)),
              icon: Icon(Icons.copy, color: AppColors.textSecondary, size: 18),
              tooltip: 'Copiar chave Pix',
            ),
          ],
        ),
      ),
    );
  }
}

class _PostsTab extends StatelessWidget {
  const _PostsTab({required this.profile, required this.isOwn});

  final OngProfile profile;
  final bool isOwn;

  Future<void> _confirmDelete(BuildContext context, Post post) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir post'),
        content: const Text('Tem certeza que deseja excluir este post?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      removePost(posts, post.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!isOwn) {
      return SignalBuilder(
        builder: (context) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Text(
            'Conteúdo ainda não implementado neste protótipo',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
      );
    }

    return SignalBuilder(
      builder: (context) {
        final ownPosts = posts.value
            .where((post) => post.authorName == profile.name)
            .toList();

        if (ownPosts.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text(
              'Você ainda não publicou nenhum post.',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          );
        }

        return Column(
          children: ownPosts
              .map(
                (post) => PostCard(
                  post: post,
                  onLikeTap: () => togglePostLike(posts, post.id),
                  onCommentTap: () =>
                      showCommentsSheet(context, posts, post.id),
                  onDelete: () => _confirmDelete(context, post),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event, required this.onTap});

  final OngEvent event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.accentOrange,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${event.day}\n${event.monthAbbreviation}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textWhite,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: const TextStyle(
                      color: AppColors.textWhite,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    event.time,
                    style: const TextStyle(
                      color: AppColors.textWhite,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CreateEventCard extends StatelessWidget {
  const _CreateEventCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SignalBuilder(
        builder: (context) => Container(
          width: 110,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.border,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.add_circle_outline, color: AppColors.textPrimary),
              const SizedBox(height: 4),
              Text(
                'Criar evento',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textPrimary, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileTabs extends StatelessWidget {
  const _ProfileTabs();

  @override
  Widget build(BuildContext context) {
    const labels = ['Mais sobre', 'Posts', 'Avaliações'];

    return SignalBuilder(
      builder: (context) {
        final active = ongProfileTabIndex.value;
        return Row(
          children: List.generate(labels.length, (index) {
            final isActive = index == active;
            return Padding(
              padding: const EdgeInsets.only(right: 24),
              child: GestureDetector(
                onTap: () => ongProfileTabIndex.value = index,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      labels[index],
                      style: TextStyle(
                        color: isActive
                            ? AppColors.textPrimary
                            : AppColors.textSecondary,
                        fontWeight: isActive
                            ? FontWeight.bold
                            : FontWeight.normal,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (isActive)
                      Container(
                        width: 70,
                        height: 2,
                        color: AppColors.textPrimary,
                      ),
                  ],
                ),
              ),
            );
          }),
        );
      },
    );
  }
}

class _ReviewsTab extends StatelessWidget {
  const _ReviewsTab();

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildTab(context));
  }

  Widget _buildTab(BuildContext context) {
    final profile = ongProfile.value;
    final reviews = ongReviews.value;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Column(
            children: [
              Container(
                width: 120,
                height: 110,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(56),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.primaryDark,
                      offset: Offset(0, 6),
                      blurRadius: 0,
                    ),
                  ],
                ),
                child: Text(
                  '${profile.rating}',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              StarRating(rating: profile.rating),
              const SizedBox(height: 6),
              Text(
                '$ongTotalReviews avaliações',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Divider(color: AppColors.border),
        ...reviews.map((review) => _ReviewTile(review: review)),
      ],
    );
  }
}

class _ReviewTile extends StatelessWidget {
  const _ReviewTile({required this.review});

  final Review review;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildTile(context));
  }

  Widget _buildTile(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.border,
                child: Icon(Icons.person, color: AppColors.textSecondary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.authorName,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          '${review.rating} ',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                        _HalfStarRating(rating: review.rating),
                        const SizedBox(width: 8),
                        Text(
                          review.date,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (review.comment != null) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.border.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                review.comment!,
                style: TextStyle(color: AppColors.textPrimary, height: 1.4),
              ),
            ),
          ],
          const SizedBox(height: 4),
          Divider(color: AppColors.border),
        ],
      ),
    );
  }
}

class _HalfStarRating extends StatelessWidget {
  const _HalfStarRating({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildStars(context));
  }

  Widget _buildStars(BuildContext context) {
    final fullStars = rating.floor();
    final hasHalfStar = rating - fullStars >= 0.5;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        IconData icon;
        if (index < fullStars) {
          icon = Icons.star_rounded;
        } else if (index == fullStars && hasHalfStar) {
          icon = Icons.star_half_rounded;
        } else {
          icon = Icons.star_outline_rounded;
        }
        return Icon(icon, size: 16, color: AppColors.textPrimary);
      }),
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
