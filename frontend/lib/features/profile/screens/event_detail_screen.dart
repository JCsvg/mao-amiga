import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/ong_profile.dart';
import '../profile_controller.dart';
import 'event_form_screen.dart';

class EventDetailScreen extends StatelessWidget {
  /// Se [isOwn] for `true`, mostra editar/excluir e a lista de inscritos.
  /// Caso contrário, é só visualização (com a contagem de inscritos, sem a
  /// lista — ela é privada da ONG).
  const EventDetailScreen({
    super.key,
    required this.profile,
    required this.eventId,
    required this.isOwn,
  });

  final OngProfile profile;
  final String eventId;
  final bool isOwn;

  void _edit(BuildContext context, OngEvent event) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => EventFormScreen(existingEvent: event)),
    );
  }

  Future<void> _delete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir evento'),
        content: const Text('Tem certeza que deseja excluir este evento?'),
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
      removeOwnEvent(eventId);
      if (context.mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildScreen(context));
  }

  Widget _buildScreen(BuildContext context) {
    final eventsSource = isOwn ? ongProfile.value.events : profile.events;
    final event = eventsSource.firstWhere((event) => event.id == eventId);

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
        title: Text(
          'Evento',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: isOwn
            ? [
                IconButton(
                  onPressed: () => _edit(context, event),
                  icon: Icon(Icons.edit_outlined, color: AppColors.textPrimary),
                ),
                IconButton(
                  onPressed: () => _delete(context),
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                ),
              ]
            : null,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (event.imageAssets.isNotEmpty)
            SizedBox(
              height: 160,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: event.imageAssets.length,
                separatorBuilder: (context, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) => ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    event.imageAssets[index],
                    width: 220,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          if (event.imageAssets.isNotEmpty) const SizedBox(height: 20),
          Text(
            event.title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _InfoRow(
            icon: Icons.calendar_today_outlined,
            text:
                '${event.day}/${event.date.month.toString().padLeft(2, '0')}/${event.date.year}'
                ' · ${event.time}',
          ),
          if (event.location.isNotEmpty)
            _InfoRow(icon: Icons.location_on_outlined, text: event.location),
          _InfoRow(
            icon: Icons.group_outlined,
            text: '${event.attendees.length} inscrito(s)',
          ),
          if (event.description.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              'Descrição',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Text(
              event.description,
              style: TextStyle(color: AppColors.textPrimary, height: 1.4),
            ),
          ],
          if (isOwn) ...[
            const SizedBox(height: 20),
            Text(
              'Inscritos',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
            const SizedBox(height: 8),
            if (event.attendees.isEmpty)
              Text(
                'Nenhuma inscrição ainda.',
                style: TextStyle(color: AppColors.textSecondary),
              )
            else
              ...event.attendees.map(
                (name) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(
                        Icons.person_outline,
                        size: 18,
                        color: AppColors.textPrimary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        name,
                        style: TextStyle(color: AppColors.textPrimary),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          children: [
            Icon(icon, size: 18, color: AppColors.textPrimary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(text, style: TextStyle(color: AppColors.textPrimary)),
            ),
          ],
        ),
      ),
    );
  }
}
