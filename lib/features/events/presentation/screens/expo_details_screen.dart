import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:expoconnects/features/events/presentation/providers/events_provider.dart';
import 'package:expoconnects/features/events/presentation/providers/registration_provider.dart';
import 'package:expoconnects/features/qr/presentation/screens/qr_pass_screen.dart';

class ExpoDetailsScreen extends ConsumerStatefulWidget {
  final String id;
  const ExpoDetailsScreen({super.key, required this.id});

  @override
  ConsumerState<ExpoDetailsScreen> createState() => _ExpoDetailsScreenState();
}

class _ExpoDetailsScreenState extends ConsumerState<ExpoDetailsScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this, 
      duration: const Duration(milliseconds: 600)
    );
    _fadeAnimation = CurvedAnimation(parent: _animController, curve: Curves.easeIn);
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final eventsAsync = ref.watch(eventsNotifierProvider);
    final exhibitorsAsync = ref.watch(expoExhibitorsProvider(widget.id));
    final isRegistered = ref.watch(isRegisteredForExpoProvider(widget.id));
    final registrations = ref.watch(registrationNotifierProvider).value ?? [];
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      extendBodyBehindAppBar: true,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: eventsAsync.when(
          data: (expos) {
            final expo = expos.firstWhere((e) => e.id == widget.id);
            return Stack(
              children: [
                CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverAppBar(
                      expandedHeight: 400,
                      pinned: true,
                      stretch: true,
                      backgroundColor: colorScheme.primary,
                      elevation: 0,
                      leading: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.3),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.white),
                            onPressed: () => context.pop(),
                          ),
                        ),
                      ),
                      flexibleSpace: FlexibleSpaceBar(
                        stretchModes: const [StretchMode.zoomBackground],
                        background: Hero(
                          tag: 'expo_image_${expo.id}',
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(expo.bannerUrl, fit: BoxFit.cover),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.black.withOpacity(0.3),
                                      Colors.transparent,
                                      colorScheme.primary.withOpacity(0.9),
                                      colorScheme.primary,
                                    ],
                                    stops: const [0.0, 0.4, 0.8, 1.0],
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 40,
                                left: 24,
                                right: 24,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: colorScheme.secondary,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        expo.categories.isNotEmpty ? expo.categories.first.toUpperCase() : 'FEATURED EVENT',
                                        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.2),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      expo.title,
                                      style: const TextStyle(
                                        color: Colors.white, 
                                        fontSize: 32, 
                                        fontWeight: FontWeight.w900,
                                        height: 1.2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Container(
                        decoration: BoxDecoration(
                          color: colorScheme.background,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                        ),
                        transform: Matrix4.translationValues(0, -32, 0),
                        padding: const EdgeInsets.all(24.0),
                        child: FadeTransition(
                          opacity: _fadeAnimation,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildInfoSection(context, expo, colorScheme),
                              const SizedBox(height: 32),
                              Text(
                                'About Event',
                                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: colorScheme.onSurface),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                expo.description,
                                style: TextStyle(fontSize: 16, color: colorScheme.onSurfaceVariant, height: 1.6),
                              ),
                              const SizedBox(height: 32),
                              Text(
                                'Exhibitors',
                                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: colorScheme.onSurface),
                              ),
                              const SizedBox(height: 16),
                              exhibitorsAsync.when(
                                data: (exhibitors) => exhibitors.isEmpty
                                    ? Text('No exhibitors announced yet.', style: TextStyle(color: colorScheme.onSurfaceVariant))
                                    : ListView.builder(
                                        shrinkWrap: true,
                                        padding: EdgeInsets.zero,
                                        physics: const NeverScrollableScrollPhysics(),
                                        itemCount: exhibitors.length,
                                        itemBuilder: (context, index) => _buildExhibitorTile(context, exhibitors[index], colorScheme),
                                      ),
                                loading: () => const Center(child: CircularProgressIndicator()),
                                error: (e, s) => Text('Failed to load exhibitors: $e'),
                              ),
                              const SizedBox(height: 120),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: _buildBottomAction(context, ref, widget.id, isRegistered, registrations, colorScheme),
                ),
              ],
            );
          },
          loading: () => Center(child: CircularProgressIndicator(color: colorScheme.primary)),
          error: (err, stack) => Center(child: Text('Error: $err', style: TextStyle(color: colorScheme.error))),
        ),
      ),
    );
  }

  Widget _buildInfoSection(BuildContext context, dynamic expo, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildDetailRow(Icons.calendar_month_rounded, 'Date', 
            '${DateFormat('MMM dd').format(expo.startDate)} - ${DateFormat('MMM dd, yyyy').format(expo.endDate)}', colorScheme),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: colorScheme.outlineVariant, height: 1),
          ),
          _buildDetailRow(Icons.location_on_rounded, 'Location', expo.location, colorScheme),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: colorScheme.outlineVariant, height: 1),
          ),
          _buildDetailRow(Icons.access_time_rounded, 'Time', '09:00 AM - 06:00 PM', colorScheme),
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value, ColorScheme colorScheme) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: colorScheme.primary.withOpacity(0.08), 
            borderRadius: BorderRadius.circular(14)
          ),
          child: Icon(icon, color: colorScheme.primary, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(fontSize: 13, color: colorScheme.onSurfaceVariant, fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(value, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildExhibitorTile(BuildContext context, dynamic company, ColorScheme colorScheme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: ListTile(
        onTap: () => context.push('/exhibitor-profile/${company.id}'),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: company.logoUrl != null && company.logoUrl.isNotEmpty
              ? ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.network(company.logoUrl, fit: BoxFit.cover))
              : Icon(Icons.business, color: colorScheme.primary),
        ),
        title: Text(company.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: colorScheme.onSurface)),
        subtitle: Text('Stall ${company.stallNumber}', style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 13)),
        trailing: Icon(Icons.arrow_forward_ios, size: 14, color: colorScheme.onSurfaceVariant.withOpacity(0.5)),
      ),
    );
  }

  Widget _buildBottomAction(BuildContext context, WidgetRef ref, String expoId, bool isRegistered, List registrations, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 34),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08), 
            blurRadius: 20, 
            offset: const Offset(0, -5)
          )
        ],
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: isRegistered 
          ? ElevatedButton(
              onPressed: () {
                final reg = registrations.firstWhere((r) => r.expo.id == expoId);
                Navigator.push(context, MaterialPageRoute(builder: (context) => QrPassScreen(registration: reg)));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00C853),
                foregroundColor: Colors.white,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.qr_code_2, size: 24),
                  SizedBox(width: 10),
                  Text('VIEW ENTRY PASS'),
                ],
              ),
            )
          : ElevatedButton(
              onPressed: () => ref.read(registrationNotifierProvider.notifier).register(expoId),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.confirmation_number, size: 24),
                  SizedBox(width: 10),
                  Text('GET FREE TICKET'),
                ],
              ),
            ),
    );
  }
}
