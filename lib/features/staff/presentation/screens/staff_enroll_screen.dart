import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/attendance_provider.dart';
import '../../../events/presentation/providers/events_provider.dart';
import '../../../events/data/models/expo_model.dart';

class StaffEnrollScreen extends ConsumerWidget {
  const StaffEnrollScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exposAsync = ref.watch(eventsNotifierProvider);
    final assignmentsAsync = ref.watch(staffAssignmentsProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        title: const Text('Gate Duty Requests'),
        backgroundColor: colorScheme.surface,
        surfaceTintColor: colorScheme.surface,
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ASSIGNMENT REQUESTS', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: colorScheme.onSurfaceVariant, letterSpacing: 1.2)),
                  const SizedBox(height: 8),
                  Text('Select an upcoming event to request gate duty authorization.', style: TextStyle(color: colorScheme.onSurfaceVariant)),
                ],
              ),
            ),
          ),

          exposAsync.when(
            data: (expos) {
              if (expos.isEmpty) return const SliverFillRemaining(child: Center(child: Text('No active events found.')));

              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final expo = expos[index];
                      
                      return assignmentsAsync.when(
                        data: (assignments) {
                          final assignment = assignments.where((a) => a['expo']['_id'] == expo.id).firstOrNull;
                          final status = assignment?['status'];

                          return _buildStaffEnrollCard(context, ref, expo, status, colorScheme);
                        },
                        loading: () => const SizedBox(),
                        error: (_, __) => const SizedBox(),
                      );
                    },
                    childCount: expos.length,
                  ),
                ),
              );
            },
            loading: () => const SliverFillRemaining(child: Center(child: CircularProgressIndicator())),
            error: (e, _) => SliverFillRemaining(child: Center(child: Text('Error: $e'))),
          ),
        ],
      ),
    );
  }

  Widget _buildStaffEnrollCard(BuildContext context, WidgetRef ref, ExpoModel expo, String? status, ColorScheme colorScheme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(expo.bannerUrl, width: 60, height: 60, fit: BoxFit.cover),
            ),
            title: Text(expo.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(DateFormat('MMM dd, yyyy').format(expo.startDate)),
            trailing: _buildStatusBadge(status, colorScheme),
          ),
          if (status == null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: ElevatedButton(
                onPressed: () => _requestAssignment(context, ref, expo.id),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('REQUEST DUTY'),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String? status, ColorScheme colorScheme) {
    if (status == null) return const SizedBox();

    Color color = Colors.grey;
    if (status == 'approved') color = Colors.green;
    if (status == 'pending') color = Colors.orange;
    if (status == 'rejected') color = Colors.red;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
      child: Text(status.toUpperCase(), style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  Future<void> _requestAssignment(BuildContext context, WidgetRef ref, String expoId) async {
    try {
      await ref.read(attendanceNotifierProvider.notifier).requestAssignment(expoId);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Request submitted! Waiting for Admin approval.'), backgroundColor: Colors.indigo),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed: $e'), backgroundColor: Colors.red));
      }
    }
  }
}
