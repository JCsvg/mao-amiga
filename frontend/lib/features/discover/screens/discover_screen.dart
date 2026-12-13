import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/post_actions.dart';
import '../../home/widgets/comments_sheet.dart';
import '../../home/widgets/post_card.dart';
import '../discover_controller.dart';
import '../widgets/filter_sheet.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: _SearchBar(
            onFilterTap: () => showDiscoverFilterSheet(context),
          ),
        ),
        const _ActiveFiltersBar(),
        const _MatchingEventsSection(),
        Expanded(
          child: SignalBuilder(
            builder: (context) {
              final posts = filteredDiscoverPosts.value;

              if (posts.isEmpty) {
                return Center(
                  child: Text(
                    'Nenhum resultado encontrado',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.only(top: 4),
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  final post = posts[index];
                  return PostCard(
                    post: post,
                    onLikeTap: () => togglePostLike(discoverPosts, post.id),
                    onCommentTap: () =>
                        showCommentsSheet(context, discoverPosts, post.id),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ActiveFiltersBar extends StatelessWidget {
  const _ActiveFiltersBar();

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildBar(context));
  }

  Widget _buildBar(BuildContext context) {
    final category = selectedCategory.value;
    final start = eventRangeStart.value;
    final end = eventRangeEnd.value;

    if (category == null && (start == null || end == null)) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          if (category != null)
            Chip(
              label: Text(category),
              onDeleted: () => selectedCategory.value = null,
              backgroundColor: AppColors.background,
              labelStyle: const TextStyle(color: AppColors.textWhite),
              deleteIconColor: AppColors.textWhite,
            ),
          if (start != null && end != null)
            Chip(
              label: Text(
                'Eventos: ${_formatDate(start)} - ${_formatDate(end)}',
              ),
              onDeleted: () {
                eventRangeStart.value = null;
                eventRangeEnd.value = null;
              },
              backgroundColor: AppColors.background,
              labelStyle: const TextStyle(color: AppColors.textWhite),
              deleteIconColor: AppColors.textWhite,
            ),
        ],
      ),
    );
  }
}

class _MatchingEventsSection extends StatelessWidget {
  const _MatchingEventsSection();

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildSection(context));
  }

  Widget _buildSection(BuildContext context) {
    if (!hasActiveEventRange) return const SizedBox.shrink();

    final events = matchingEvents.value;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Eventos no período',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          if (events.isEmpty)
            Text(
              'Nenhum evento encontrado nesse período.',
              style: TextStyle(color: AppColors.textSecondary),
            )
          else
            ...events.map(
              (matched) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('•  ', style: TextStyle(color: AppColors.textPrimary)),
                    Expanded(
                      child: Text(
                        '${matched.event.title} — ${matched.ong.name}\n'
                        '${_formatDate(matched.event.date)}, ${matched.event.time}',
                        style: TextStyle(color: AppColors.textPrimary),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.onFilterTap});

  final VoidCallback onFilterTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          const Icon(Icons.search, color: AppColors.textWhite),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              onChanged: (value) => searchQuery.value = value,
              style: const TextStyle(color: AppColors.textWhite),
              cursorColor: AppColors.textWhite,
              decoration: const InputDecoration(
                hintText: 'Pesquisar ONGs e projetos',
                hintStyle: TextStyle(color: AppColors.textMuted),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          Container(width: 1, height: 24, color: AppColors.textMuted),
          IconButton(
            onPressed: onFilterTap,
            icon: const Icon(Icons.tune, color: AppColors.textWhite),
          ),
        ],
      ),
    );
  }
}
