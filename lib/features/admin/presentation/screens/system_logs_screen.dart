import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/admin_provider.dart';
import 'package:expoconnects/features/admin/data/models/log_model.dart';

class SystemLogsScreen extends ConsumerWidget {
  const SystemLogsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(systemLogsNotifierProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        title: const Text('System Logs'),
        backgroundColor: colorScheme.surface,
        surfaceTintColor: colorScheme.surface,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(systemLogsNotifierProvider),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(systemLogsNotifierProvider),
        child: logsAsync.when(
          data: (logs) => logs.isEmpty
              ? _buildEmptyState(colorScheme)
              : ListView.separated(
                  padding: const EdgeInsets.all(24),
                  itemCount: logs.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final log = logs[index];
                    return _buildLogCard(context, log, colorScheme);
                  },
                ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, s) => Center(child: Text('Error: $e', style: TextStyle(color: colorScheme.error))),
        ),
      ),
    );
  }

  Widget _buildEmptyState(ColorScheme colorScheme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.terminal_rounded, size: 80, color: colorScheme.onSurfaceVariant.withOpacity(0.5)),
          const SizedBox(height: 20),
          Text('No system logs found', style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 18)),
        ],
      ),
    );
  }

  Widget _buildLogCard(BuildContext context, LogModel log, ColorScheme colorScheme) {
    final color = _getLogColor(log.level);
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.1)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 5)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
            child: Text(log.level, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(log.message, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: colorScheme.onSurface)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.access_time, size: 12, color: colorScheme.onSurfaceVariant.withOpacity(0.5)),
                    const SizedBox(width: 4),
                    Text(
                      DateFormat('MMM dd, hh:mm:ss a').format(log.timestamp),
                      style: TextStyle(color: colorScheme.onSurfaceVariant.withOpacity(0.6), fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getLogColor(String level) {
    switch (level) {
      case 'ERROR': return Colors.red;
      case 'SUCCESS': return Colors.green;
      case 'AUTH': return Colors.purple;
      default: return Colors.blue;
    }
  }
}
