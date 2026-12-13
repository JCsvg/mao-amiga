import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../discover_controller.dart';

void showDiscoverFilterSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => const _FilterSheet(),
  );
}

class _FilterSheet extends StatelessWidget {
  const _FilterSheet();

  Future<void> _pickEventRange(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 2),
      initialDateRange:
          eventRangeStart.value != null && eventRangeEnd.value != null
          ? DateTimeRange(
              start: eventRangeStart.value!,
              end: eventRangeEnd.value!,
            )
          : null,
    );
    if (picked != null) {
      eventRangeStart.value = picked.start;
      eventRangeEnd.value = picked.end;
    }
  }

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildSheet(context));
  }

  Widget _buildSheet(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Filtrar busca',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Categoria/causa da ONG',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
            const SizedBox(height: 10),
            SignalBuilder(
              builder: (context) {
                final selected = selectedCategory.value;
                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: availableCategories.map((category) {
                    final isSelected = category == selected;
                    return ChoiceChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (value) {
                        selectedCategory.value = value ? category : null;
                      },
                      selectedColor: AppColors.background,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? AppColors.textWhite
                            : AppColors.textPrimary,
                      ),
                      backgroundColor: AppColors.surface,
                      side: BorderSide(color: AppColors.border),
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 24),
            Text(
              'Eventos entre datas',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
            const SizedBox(height: 10),
            SignalBuilder(
              builder: (context) {
                final start = eventRangeStart.value;
                final end = eventRangeEnd.value;
                return Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _pickEventRange(context),
                        icon: const Icon(
                          Icons.calendar_today_outlined,
                          size: 18,
                        ),
                        label: Text(
                          start != null && end != null
                              ? '${_formatDate(start)} - ${_formatDate(end)}'
                              : 'Selecionar período',
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.textPrimary,
                          side: BorderSide(color: AppColors.border),
                        ),
                      ),
                    ),
                    if (start != null && end != null)
                      IconButton(
                        onPressed: () {
                          eventRangeStart.value = null;
                          eventRangeEnd.value = null;
                        },
                        icon: Icon(Icons.close, color: AppColors.textSecondary),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      clearDiscoverFilters();
                      Navigator.of(context).pop();
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.textPrimary,
                      side: BorderSide(color: AppColors.border),
                    ),
                    child: const Text('Limpar filtros'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.background,
                    ),
                    child: const Text(
                      'Aplicar',
                      style: TextStyle(color: AppColors.textWhite),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
