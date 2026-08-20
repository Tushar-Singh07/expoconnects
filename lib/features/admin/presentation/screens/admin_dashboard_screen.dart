import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:go_router/go_router.dart';
import 'package:expoconnects/features/notifications/presentation/providers/notification_provider.dart';
import 'package:expoconnects/core/theme/app_theme.dart';
import '../providers/admin_provider.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(adminNotifierProvider);
    final unreadCount = ref.watch(unreadCountProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(adminNotifierProvider);
          ref.invalidate(notificationNotifierProvider);
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            // Modern Sliver Header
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
                          Text('System Status', style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 14, fontWeight: FontWeight.w500)),
                          Text('Mission Control', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
                        ],
                      ),
                      _buildProfileActions(context, unreadCount, colorScheme),
                    ],
                  ),
                ),
              ),
            ),

            // Statistics Grid
            statsAsync.when(
              data: (stats) => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          _buildStatCard(
                            context, 
                            'Expos', 
                            '${stats.totalExpos}', 
                            Icons.event_rounded, 
                            Colors.blue,
                            () => context.push('/add-expo'),
                          ),
                          const SizedBox(width: 16),
                          _buildStatCard(
                            context, 
                            'Exhibitors', 
                            '${stats.totalExhibitors}', 
                            Icons.business_rounded, 
                            Colors.orange,
                            () => context.push('/user-management'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _buildStatCard(
                            context, 
                            'Visitors', 
                            '${stats.totalVisitors}', 
                            Icons.people_alt_rounded, 
                            Colors.green,
                            () => context.push('/user-management'),
                          ),
                          const SizedBox(width: 16),
                          _buildStatCard(
                            context, 
                            'Total Leads', 
                            '${stats.totalLeads}', 
                            Icons.leaderboard_rounded, 
                            Colors.purple,
                            () => context.push('/audit-feed'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              loading: () => const SliverFillRemaining(child: Center(child: CircularProgressIndicator())),
              error: (e, s) => SliverFillRemaining(child: Center(child: Text('Error: $e'))),
            ),

            // Growth Chart
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: colorScheme.outlineVariant),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 5))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Visitor Registration Trend', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: colorScheme.onSurface)),
                      const SizedBox(height: 24),
                      statsAsync.when(
                        data: (stats) => SizedBox(
                          height: 200,
                          child: LineChart(
                            LineChartData(
                              gridData: const FlGridData(show: false),
                              titlesData: const FlTitlesData(show: false),
                              borderData: FlBorderData(show: false),
                              lineBarsData: [
                                LineChartBarData(
                                  spots: stats.registrationTrend.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value.toDouble())).toList(),
                                  isCurved: true,
                                  color: colorScheme.primary,
                                  barWidth: 4,
                                  isStrokeCapRound: true,
                                  dotData: const FlDotData(show: false),
                                  belowBarData: BarAreaData(show: true, color: colorScheme.primary.withOpacity(0.1)),
                                ),
                              ],
                            ),
                          ),
                        ),
                        loading: () => const SizedBox(height: 200),
                        error: (e, s) => const SizedBox(height: 200),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Management Section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Management', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
                    const SizedBox(height: 16),
                    _buildManagementTile(context, colorScheme, 'Global Audit Feed', 'Live entries & leads', Icons.stream_rounded, Colors.red, () => context.push('/audit-feed')),
                    _buildManagementTile(context, colorScheme, 'Enrollment Requests', 'Approve exhibitor participation', Icons.assignment_turned_in_rounded, Colors.orange, () => context.push('/enrollment-approvals')),
                    _buildManagementTile(context, colorScheme, 'Staff Duty Requests', 'Review gate duty assignments', Icons.security_rounded, Colors.blue, () => context.push('/staff-approvals')),
                    _buildManagementTile(context, colorScheme, 'User Management', 'Approve exhibitors/staff', Icons.manage_accounts_rounded, colorScheme.primary, () => context.push('/user-management')),
                    _buildManagementTile(context, colorScheme, 'Manage Exhibitions', 'Create & edit events', Icons.event_note_rounded, Colors.blue, () => context.push('/add-expo')),
                    _buildManagementTile(context, colorScheme, 'System Logs', 'View technical events', Icons.terminal_rounded, colorScheme.onSurfaceVariant, () => context.push('/system-logs')),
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

  Widget _buildStatCard(BuildContext context, String label, String value, IconData icon, Color color, VoidCallback onTap) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    // Adjust colors for better contrast in dark mode
    final cardColor = isDark ? color.withOpacity(0.15) : color.withOpacity(0.1);
    final contentColor = isDark ? Color.lerp(color, Colors.white, 0.4) ?? color : color;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: color.withOpacity(isDark ? 0.3 : 0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(isDark ? 0.25 : 0.15), 
                    shape: BoxShape.circle
                  ),
                  child: Icon(icon, color: contentColor, size: 22),
                ),
                const SizedBox(height: 16),
                Text(
                  value, 
                  style: TextStyle(
                    fontSize: 26, 
                    fontWeight: FontWeight.bold, 
                    color: contentColor,
                    letterSpacing: -1,
                  )
                ),
                Text(
                  label, 
                  style: TextStyle(
                    color: theme.colorScheme.onSurfaceVariant, 
                    fontSize: 13, 
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.2,
                  )
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildManagementTile(BuildContext context, ColorScheme colorScheme, String title, String subtitle, IconData icon, Color color, VoidCallback onTap) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: color, size: 26),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title, 
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: colorScheme.onSurface)
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle, 
                        style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 13)
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, color: colorScheme.onSurfaceVariant.withOpacity(0.5)),
              ],
            ),
          ),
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
            backgroundColor: colorScheme.primaryContainer,
            child: Text('AD', style: TextStyle(color: colorScheme.onPrimaryContainer, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
        ),
      ],
    );
  }
}
