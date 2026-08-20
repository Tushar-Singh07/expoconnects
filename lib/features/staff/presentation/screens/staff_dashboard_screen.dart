import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:expoconnects/features/notifications/presentation/providers/notification_provider.dart';
import '../providers/attendance_provider.dart';

class StaffDashboardScreen extends ConsumerWidget {
  const StaffDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entriesCount = ref.watch(todayEntriesCountProvider);
    final unreadNotesCount = ref.watch(unreadCountProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(attendanceNotifierProvider);
          ref.invalidate(notificationNotifierProvider);
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            // Modern Header
            SliverAppBar(
              expandedHeight: 140,
              floating: true,
              pinned: true,
              elevation: 0,
              backgroundColor: colorScheme.surface,
              surfaceTintColor: colorScheme.surface,
              flexibleSpace: FlexibleSpaceBar(
                background: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 60, 24, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Ready for Duty', style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 14, fontWeight: FontWeight.w500)),
                          Text('Gate Operations', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
                        ],
                      ),
                      _buildProfileActions(context, unreadNotesCount, colorScheme),
                    ],
                  ),
                ),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.all(24),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Entry Management', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
                    Text('Gate: North Entrance', style: TextStyle(color: colorScheme.onSurfaceVariant)),
                    const SizedBox(height: 30),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [colorScheme.primary, colorScheme.secondary]),
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [BoxShadow(color: colorScheme.primary.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))],
                      ),
                      child: Column(
                        children: [
                          Text('Today\'s Total Entries', style: TextStyle(color: colorScheme.onPrimary.withOpacity(0.8), fontSize: 16, fontWeight: FontWeight.w500)),
                          const SizedBox(height: 10),
                          Text(
                            '$entriesCount',
                            style: TextStyle(color: colorScheme.onPrimary, fontSize: 56, fontWeight: FontWeight.w900, letterSpacing: -1),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    _buildActionCard(
                      context,
                      colorScheme,
                      'VERIFY ENTRY',
                      'Scan visitor QR to grant access',
                      Icons.qr_code_scanner_rounded,
                      Colors.green,
                      () => context.push('/verify-entry'),
                    ),
                    const SizedBox(height: 16),
                    _buildActionCard(
                      context,
                      colorScheme,
                      'ENROLL IN EVENT',
                      'Apply for duty at new exhibitions',
                      Icons.add_task_rounded,
                      Colors.blue,
                      () => context.push('/staff-enroll'),
                    ),
                    const SizedBox(height: 16),
                    _buildActionCard(
                      context,
                      colorScheme,
                      'VIEW ENTRY LOGS',
                      'Check recent visitor entries',
                      Icons.history_rounded,
                      Colors.orange,
                      () => context.push('/entry-logs'),
                    ),
                    const SizedBox(height: 40),
                    _buildNoticeBoard(colorScheme),
                    const SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Recent Activity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
                        TextButton(onPressed: () => context.push('/entry-logs'), child: const Text('See All')),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildRecentActivityList(ref, colorScheme),
                  ],
                ),
              ),
            ),
            
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }

  Widget _buildNoticeBoard(ColorScheme colorScheme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colorScheme.primary.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.campaign_rounded, color: colorScheme.primary, size: 20),
              const SizedBox(width: 8),
              Text('DAILY BRIEFING', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: colorScheme.primary, letterSpacing: 1.2)),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Ensure all VIP guests are directed to the North Lounge. Stay hydrated and report any technical issues to the Admin immediately.',
            style: TextStyle(fontSize: 14, height: 1.5, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivityList(WidgetRef ref, ColorScheme colorScheme) {
    final logsAsync = ref.watch(attendanceNotifierProvider);

    return logsAsync.when(
      data: (logs) => logs.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Text('No entries recorded today', style: TextStyle(color: colorScheme.onSurfaceVariant.withOpacity(0.5))),
              ),
            )
          : Column(
              children: logs.take(5).map((log) => _buildMiniLogCard(log, colorScheme)).toList(),
            ),
      loading: () => const Center(child: Padding(padding: EdgeInsets.all(20), child: CircularProgressIndicator())),
      error: (e, s) => Text('Error loading activity', style: TextStyle(color: colorScheme.error)),
    );
  }

  Widget _buildMiniLogCard(dynamic log, ColorScheme colorScheme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.green.withOpacity(0.1),
            child: const Icon(Icons.person_outline_rounded, color: Colors.green, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(log.visitorName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text(log.expoTitle, style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 12)),
              ],
            ),
          ),
          Text(
            _formatTime(log.entryTime),
            style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    return "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";
  }

  Widget _buildActionCard(BuildContext context, ColorScheme colorScheme, String title, String subtitle, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: colorScheme.outlineVariant),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 30),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
                  Text(subtitle, style: TextStyle(fontSize: 14, color: colorScheme.onSurfaceVariant)),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: colorScheme.onSurfaceVariant.withOpacity(0.3)),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileActions(BuildContext context, int unreadCount, ColorScheme colorScheme) {
    return Row(
      children: [
        Stack(
          children: [
            IconButton(
              icon: Icon(Icons.notifications_none_rounded, size: 28, color: colorScheme.onSurface),
              onPressed: () => context.push('/notifications'),
            ),
            if (unreadCount > 0)
              Positioned(
                right: 12,
                top: 12,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                ),
              ),
          ],
        ),
        const SizedBox(width: 8),
        InkWell(
          onTap: () => context.push('/profile'),
          borderRadius: BorderRadius.circular(20),
          child: CircleAvatar(
            radius: 20,
            backgroundColor: colorScheme.secondaryContainer,
            child: Text('ST', style: TextStyle(color: colorScheme.onSecondaryContainer, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
        ),
      ],
    );
  }
}
