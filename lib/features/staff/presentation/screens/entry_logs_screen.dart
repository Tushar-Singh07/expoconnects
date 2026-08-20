import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/attendance_provider.dart';

class EntryLogsScreen extends ConsumerWidget {
  const EntryLogsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(attendanceNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Recent Entries')),
      body: logsAsync.when(
        data: (logs) => logs.isEmpty
            ? const Center(child: Text('No entries recorded today.'))
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: logs.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (context, index) {
                  final log = logs[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: Colors.indigo.withOpacity(0.1),
                      child: const Icon(Icons.person, color: Colors.indigo),
                    ),
                    title: Text(log.visitorName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(log.expoTitle),
                    trailing: Text(
                      DateFormat('hh:mm a').format(log.entryTime),
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
