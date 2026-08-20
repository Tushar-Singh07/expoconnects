import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:expoconnects/features/events/presentation/providers/registration_provider.dart';
import 'package:expoconnects/features/qr/presentation/screens/qr_pass_screen.dart';
import 'package:expoconnects/core/theme/app_theme.dart';

class RegistrationHistoryScreen extends ConsumerWidget {
  const RegistrationHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final registrationsAsync = ref.watch(registrationNotifierProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        title: const Text('My Tickets'),
        backgroundColor: colorScheme.surface,
        surfaceTintColor: colorScheme.surface,
      ),
      body: RefreshIndicator(
        color: colorScheme.primary,
        onRefresh: () async => ref.invalidate(registrationNotifierProvider),
        child: registrationsAsync.when(
          data: (registrations) => registrations.isEmpty
              ? _buildEmptyState(context, colorScheme)
              : ListView.separated(
                  physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  itemCount: registrations.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 20),
                  itemBuilder: (context, index) {
                    final reg = registrations[index];
                    return _buildModernHistoryCard(context, reg, colorScheme);
                  },
                ),
          loading: () => Center(child: CircularProgressIndicator(color: colorScheme.primary)),
          error: (e, s) => Center(child: Text('Error: $e', style: TextStyle(color: colorScheme.error))),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, ColorScheme colorScheme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: colorScheme.primary.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.confirmation_number_outlined, size: 80, color: colorScheme.primary.withOpacity(0.5)),
          ),
          const SizedBox(height: 32),
          Text('No Tickets Yet', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: colorScheme.onSurface)),
          const SizedBox(height: 12),
          Text('You haven\'t registered for any expos yet.\nDiscover amazing events near you!', textAlign: TextAlign.center, style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 16, height: 1.5)),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: () => context.go('/'),
            child: const Text('EXPLORE EVENTS'),
          ),
        ],
      ),
    );
  }

  Widget _buildModernHistoryCard(BuildContext context, dynamic reg, ColorScheme colorScheme) {
    final isAttended = reg.status == 'attended';
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.04), 
            blurRadius: 20, 
            offset: const Offset(0, 8)
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => QrPassScreen(registration: reg))),
            child: Row(
              children: [
                SizedBox(
                  width: 110,
                  height: 130,
                  child: Image.network(
                    reg.expo.bannerUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: colorScheme.primaryContainer, 
                      child: Icon(Icons.image, color: colorScheme.onPrimaryContainer)
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          reg.expo.title, 
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: colorScheme.onSurface, height: 1.2), 
                          maxLines: 2, 
                          overflow: TextOverflow.ellipsis
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(Icons.calendar_today_rounded, size: 12, color: colorScheme.primary),
                            const SizedBox(width: 6),
                            Text(
                              DateFormat('MMM dd, yyyy').format(reg.expo.startDate), 
                              style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 12, fontWeight: FontWeight.w500)
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: (isAttended ? const Color(0xFF00C853) : colorScheme.primary).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            isAttended ? 'ATTENDED' : 'CONFIRMED',
                            style: TextStyle(
                              color: isAttended ? const Color(0xFF00C853) : colorScheme.primary, 
                              fontSize: 10, 
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withOpacity(0.1),
                      shape: BoxShape.circle
                    ),
                    child: Icon(Icons.qr_code_2_rounded, color: colorScheme.primary, size: 24),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
