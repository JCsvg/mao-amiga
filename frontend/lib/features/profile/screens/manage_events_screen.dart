import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../profile_controller.dart';
import 'event_detail_screen.dart';

class ManageEventsScreen extends StatelessWidget {
  const ManageEventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildScreen(context));
  }

  Widget _buildScreen(BuildContext context) {
    final joinedEvents = userProfile.value.joinedEventIds
        .map(findEventById)
        .where((match) => match != null)
        .map((match) => match!)
        .toList();

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
        title: Text(
          'Gerenciar eventos',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: joinedEvents.isEmpty
          ? Center(
              child: Text(
                'Você não está inscrito em nenhum evento.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: joinedEvents.length,
              separatorBuilder: (context, _) =>
                  Divider(color: AppColors.border, height: 1),
              itemBuilder: (context, index) {
                final match = joinedEvents[index];
                final ong = match.ong;
                final event = match.event;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => EventDetailScreen(
                                profile: ong,
                                eventId: event.id,
                                isOwn: false,
                              ),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                event.title,
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${ong.name} · ${event.day}/'
                                '${event.date.month.toString().padLeft(2, '0')}'
                                ' · ${event.time}',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => cancelEventRegistration(event.id),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.accentOrangeDark,
                        ),
                        child: const Text('Cancelar inscrição'),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
