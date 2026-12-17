import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import '../data/meeting_repository.dart';
import '../services/notification_service.dart';
import 'meeting_form_page.dart';

class MeetingDetailPage extends StatelessWidget {
  final int meetingId;

  const MeetingDetailPage({super.key, required this.meetingId});

  @override
  Widget build(BuildContext context) {
    final repo = MeetingRepository();

    return ValueListenableBuilder(
      valueListenable: repo.box.listenable(keys: [meetingId]),
      builder: (context, _, _) {
        final m = repo.byId(meetingId);
        if (m == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Meeting sudah dihapus')),
          );
        }

        final fmt = DateFormat('dd/MM/yyyy HH:mm');
        return Scaffold(
          appBar: AppBar(
            title: const Text('Detail Meeting'),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: m.done
                    ? null
                    : () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MeetingFormPage(meeting: m),
                          ),
                        ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(m.title, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              ListTile(
                leading: const Icon(Icons.schedule),
                title: Text(fmt.format(m.dateTime)),
                subtitle: Text('Pengingat: ${fmt.format(m.reminderAt)}'),
              ),
              ListTile(
                leading: const Icon(Icons.place),
                title: Text(m.location.isEmpty ? '-' : m.location),
              ),
              ListTile(
                leading: const Icon(Icons.notes),
                title: Text(m.description.isEmpty ? '-' : m.description),
              ),
              const SizedBox(height: 16),
              if (!m.done)
                FilledButton.icon(
                  icon: const Icon(Icons.check),
                  label: const Text('Tandai Selesai'),
                  onPressed: () async {
                    await NotificationService.cancel(m.id!);
                    await repo.update(m.copyWith(done: true));
                  },
                )
              else
                const Chip(
                  avatar: Icon(Icons.check_circle),
                  label: Text('Meeting selesai'),
                ),
            ],
          ),
        );
      },
    );
  }
}