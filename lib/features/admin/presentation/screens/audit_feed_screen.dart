import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/admin_provider.dart';

class AuditFeedScreen extends ConsumerWidget {
  const AuditFeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auditAsync = ref.watch(auditFeedNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Global Audit Feed'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(auditFeedNotifierProvider),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(auditFeedNotifierProvider),
        child: auditAsync.when(
          data: (feed) => feed.isEmpty
              ? _buildEmptyState()
              : ListView.separated(
                  padding: const EdgeInsets.all(20),
                  itemCount: feed.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = feed[index];
                    return _buildAuditCard(context, item);
                  },
                ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, s) => Center(child: Text('Error: $e')),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history_toggle_off, size: 80, color: Colors.grey),
          SizedBox(height: 20),
          Text('No recent activity found', style: TextStyle(color: Colors.grey, fontSize: 18)),
        ],
      ),
    );
  }

  Widget _buildAuditCard(BuildContext context, dynamic item) {
    final isEntry = item.type == 'gate_entry';
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.02), 
            blurRadius: 10, 
            offset: const Offset(0, 4)
          )
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: (isEntry ? Colors.green : Colors.blue).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            isEntry ? Icons.door_front_door_rounded : Icons.person_add_rounded,
            color: isEntry ? Colors.green : Colors.blue,
            size: 24,
          ),
        ),
        title: Text(
          item.title, 
          style: TextStyle(fontWeight: FontWeight.bold, color: colorScheme.onSurface, fontSize: 16)
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 6),
            Text(
              item.description, 
              style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 13, height: 1.4)
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.access_time_rounded, size: 12, color: colorScheme.onSurfaceVariant.withOpacity(0.6)),
                const SizedBox(width: 4),
                Text(
                  DateFormat('MMM dd, hh:mm a').format(item.timestamp),
                  style: TextStyle(
                    color: colorScheme.onSurfaceVariant.withOpacity(0.6), 
                    fontSize: 11, 
                    fontWeight: FontWeight.w500
                  ),
                ),
              ],
            ),
          ],
        ),
        isThreeLine: true,
      ),
    );
  }
}
