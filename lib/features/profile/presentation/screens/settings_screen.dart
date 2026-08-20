import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/theme_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeNotifierProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: colorScheme.surface,
        surfaceTintColor: colorScheme.surface,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildSettingSection(
            context,
            'APPEARANCE',
            [
              _buildToggleItem(
                context,
                'Dark Mode',
                'Enable system-wide dark theme',
                Icons.dark_mode_outlined,
                themeMode == ThemeMode.dark,
                (val) {
                  ref.read(themeNotifierProvider.notifier).setThemeMode(
                    val ? ThemeMode.dark : ThemeMode.light
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 32),
          _buildSettingSection(
            context,
            'NOTIFICATIONS',
            [
              _buildToggleItem(context, 'Push Notifications', 'Real-time alerts for events', Icons.notifications_active_outlined, true, (v) {}),
              _buildToggleItem(context, 'Marketing Emails', 'News about upcoming trade shows', Icons.email_outlined, false, (v) {}),
            ],
          ),
          const SizedBox(height: 32),
          _buildSettingSection(
            context,
            'PRIVACY & SECURITY',
            [
              _buildActionItem(context, 'Change Password', Icons.lock_reset_rounded, () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password reset link sent to your email!')));
              }),
              _buildActionItem(context, 'Data & Storage', Icons.storage_rounded, () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Storage optimization complete!')));
              }),
            ],
          ),
          const SizedBox(height: 48),
          Center(
            child: Text(
              'App Version: 1.0.0+1',
              style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingSection(BuildContext context, String title, List<Widget> children) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 12),
          child: Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: colorScheme.onSurfaceVariant, letterSpacing: 1.2)),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: colorScheme.outlineVariant),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 10)],
          ),
          child: Material(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(24),
            clipBehavior: Clip.antiAlias,
            child: Column(children: children),
          ),
        ),
      ],
    );
  }

  Widget _buildToggleItem(BuildContext context, String title, String subtitle, IconData icon, bool value, ValueChanged<bool> onChanged) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: colorScheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: colorScheme.primary, size: 22),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
      subtitle: Text(subtitle, style: TextStyle(fontSize: 12, color: colorScheme.onSurfaceVariant)),
      trailing: Switch.adaptive(value: value, onChanged: onChanged),
    );
  }

  Widget _buildActionItem(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: colorScheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: colorScheme.primary, size: 22),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
      trailing: Icon(Icons.chevron_right_rounded, color: colorScheme.onSurfaceVariant.withOpacity(0.5)),
    );
  }
}
