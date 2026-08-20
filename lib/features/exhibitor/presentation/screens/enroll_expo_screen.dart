import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../providers/leads_provider.dart';
import '../../../events/presentation/providers/events_provider.dart';
import '../../../events/data/models/expo_model.dart';

class EnrollExpoScreen extends ConsumerWidget {
  const EnrollExpoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exposAsync = ref.watch(eventsNotifierProvider);
    final companyAsync = ref.watch(companyNotifierProvider);
    final requestsAsync = ref.watch(enrollmentRequestsProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        title: const Text('Participate in Events'),
        backgroundColor: colorScheme.surface,
        surfaceTintColor: colorScheme.surface,
      ),
      body: companyAsync.when(
        data: (company) => CustomScrollView(
          slivers: [
            // Status Info
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('AVAILABLE EVENTS', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: colorScheme.onSurfaceVariant, letterSpacing: 1.2)),
                    const SizedBox(height: 8),
                    Text('Browse upcoming exhibitions and request your stall today.', style: TextStyle(color: colorScheme.onSurfaceVariant)),
                  ],
                ),
              ),
            ),

            // Events List
            exposAsync.when(
              data: (expos) {
                if (expos.isEmpty) return const SliverFillRemaining(child: Center(child: Text('No active events found.')));

                return SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final expo = expos[index];
                        final isAlreadyEnrolled = company.exhibitorAt.any((e) => e.id == expo.id);
                        
                        return requestsAsync.when(
                          data: (requests) {
                            final request = requests.where((r) => r['expo']['_id'] == expo.id).firstOrNull;
                            final status = isAlreadyEnrolled ? 'approved' : request?['status'];

                            return _buildExpoEnrollCard(context, ref, expo, status, colorScheme);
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
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  Widget _buildExpoEnrollCard(BuildContext context, WidgetRef ref, ExpoModel expo, String? status, ColorScheme colorScheme) {
    bool isPending = status == 'pending';
    bool isApproved = status == 'approved';
    bool isRejected = status == 'rejected';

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
                onPressed: () => _requestEnrollment(context, ref, expo.id),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('REQUEST TO JOIN'),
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

  Future<void> _requestEnrollment(BuildContext context, WidgetRef ref, String expoId) async {
    try {
      await ref.read(companyNotifierProvider.notifier).requestEnrollment(expoId);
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
