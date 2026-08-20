import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:expoconnects/features/notifications/presentation/providers/notification_provider.dart';
import 'package:expoconnects/core/theme/app_theme.dart';
import 'package:expoconnects/features/exhibitor/data/sources/exhibitor_remote_data_source.dart';
import 'package:expoconnects/features/events/data/models/expo_model.dart';
import '../../data/models/lead_model.dart';
import '../providers/leads_provider.dart';

class ExhibitorDashboardScreen extends ConsumerWidget {
  const ExhibitorDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final companyAsync = ref.watch(companyNotifierProvider);
    final leadsAsync = ref.watch(leadsNotifierProvider);
    final hotCount = ref.watch(hotLeadsCountProvider).value ?? 0;
    final unreadCount = ref.watch(unreadCountProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(companyNotifierProvider);
          ref.invalidate(leadsNotifierProvider);
          ref.invalidate(notificationNotifierProvider);
        },
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          slivers: [
            // Modern Header
            SliverAppBar(
              expandedHeight: 180,
              floating: false,
              pinned: true,
              elevation: 0,
              backgroundColor: AppTheme.primaryColor,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 60, 24, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            companyAsync.when(
                              data: (company) => Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Hello Exhibitor,', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14)),
                                    Text(company.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white), maxLines: 1, overflow: TextOverflow.ellipsis),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                                      child: Text('STALL: ${company.stallNumber}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                                    ),
                                  ],
                                ),
                              ),
                              loading: () => const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)),
                              error: (e, s) => const Text('Ready to Capture', style: TextStyle(color: Colors.white70)),
                            ),
                            _buildProfileActions(context, unreadCount, colorScheme),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(30),
                child: Container(
                  height: 30,
                  decoration: BoxDecoration(
                    color: colorScheme.background,
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
                  ),
                ),
              ),
            ),

            // Metrics Tiles
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    _buildMetricTile(
                      context, 
                      'Total Leads', 
                      '${leadsAsync.value?.length ?? 0}', 
                      Icons.analytics_rounded, 
                      AppTheme.primaryColor
                    ),
                    const SizedBox(width: 16),
                    _buildMetricTile(
                      context, 
                      'Hot Leads', 
                      '$hotCount', 
                      Icons.whatshot_rounded, 
                      Colors.orange
                    ),
                  ],
                ),
              ),
            ),

            // Quick Action Grid
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Management Console', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
                    const SizedBox(height: 16),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.1,
                      children: [
                        _buildActionTile(context, 'SCAN QR', 'Quick Capture', Icons.qr_code_scanner_rounded, Colors.blue, () => context.push('/scan')),
                        _buildActionTile(context, 'LEADS', 'View All', Icons.people_alt_rounded, Colors.green, () => context.push('/leads')),
                        _buildActionTile(context, 'CATALOG', 'Manage', Icons.inventory_2_rounded, Colors.purple, () => context.push('/product-catalog')),
                        _buildActionTile(context, 'ENROLL', 'Join Expo', Icons.add_business_rounded, Colors.orange, () => context.push('/enroll-expo')),
                        _buildActionTile(context, 'ANALYTICS', 'Insights', Icons.insights_rounded, Colors.teal, () => context.push('/lead-analytics')),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Recent Activity Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Recent Activity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
                    TextButton(onPressed: () => context.push('/leads'), child: const Text('See All')),
                  ],
                ),
              ),
            ),

            // Activity List
            leadsAsync.when(
              data: (leads) => leads.isEmpty 
                ? _buildEmptyActivity(colorScheme)
                : SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final lead = leads[index];
                          return _buildActivityCard(context, lead, colorScheme);
                        },
                        childCount: leads.take(5).length,
                      ),
                    ),
                  ),
              loading: () => const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator())),
              error: (e, s) => SliverToBoxAdapter(child: Center(child: Text('Sync Error: Tap to retry', style: TextStyle(color: colorScheme.error)))),
            ),
            
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricTile(BuildContext context, String label, String value, IconData icon, Color color) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final contentColor = isDark ? Color.lerp(color, Colors.white, 0.4) ?? color : color;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(isDark ? 0.15 : 0.1),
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
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: contentColor, size: 22),
            ),
            const SizedBox(height: 16),
            Text(value, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: contentColor, letterSpacing: -1)),
            Text(label, style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 12, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionTile(BuildContext context, String title, String sub, IconData icon, Color color, VoidCallback onTap) {
    final colorScheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: colorScheme.outlineVariant),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 12),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: colorScheme.onSurface)),
            Text(sub, style: const TextStyle(color: Colors.grey, fontSize: 10)),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityCard(BuildContext context, LeadModel lead, ColorScheme colorScheme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Material(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: _getStatusColor(lead.status).withOpacity(0.1),
            child: Text(lead.visitor.name[0].toUpperCase(), style: TextStyle(color: _getStatusColor(lead.status), fontWeight: FontWeight.bold)),
          ),
          title: Text(lead.visitor.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(lead.visitor.email, style: const TextStyle(fontSize: 12)),
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: _getStatusColor(lead.status).withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
            child: Text(lead.status.name.toUpperCase(), style: TextStyle(color: _getStatusColor(lead.status), fontSize: 9, fontWeight: FontWeight.bold)),
          ),
          onTap: () => context.push('/leads'),
        ),
      ),
    );
  }

  Widget _buildEmptyActivity(ColorScheme colorScheme) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.qr_code_2_rounded, size: 64, color: colorScheme.outlineVariant),
            const SizedBox(height: 16),
            const Text('No leads captured yet', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            TextButton(onPressed: () {}, child: const Text('Capture your first lead')),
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
              icon: const Icon(Icons.notifications_none_rounded, size: 28, color: Colors.white),
              onPressed: () => context.push('/notifications'),
            ),
            if (unreadCount > 0)
              Positioned(
                right: 12,
                top: 12,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle, border: Border.all(color: AppTheme.primaryColor, width: 2)),
                ),
              ),
          ],
        ),
        const SizedBox(width: 8),
        InkWell(
          onTap: () => context.push('/profile'),
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: AppTheme.primaryColor,
              child: const Text('EX', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ],
    );
  }

  void _showEnrollDialog(BuildContext context, WidgetRef ref) async {
    // Replaced by navigation to EnrollExpoScreen
  }

  Color _getStatusColor(LeadStatus status) {
    switch (status) {
      case LeadStatus.hot: return Colors.red;
      case LeadStatus.warm: return Colors.orange;
      case LeadStatus.cold: return Colors.blue;
      default: return Colors.grey;
    }
  }
}
