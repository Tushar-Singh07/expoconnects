import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:expoconnects/features/authentication/presentation/providers/auth_notifier.dart';
import 'package:expoconnects/core/theme/app_theme.dart';
import 'package:expoconnects/widgets/custom_text_field.dart';
import 'package:expoconnects/core/constants/user_role.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  void _showEditProfile(BuildContext context, WidgetRef ref, String currentName, String currentEmail) {
    final nameController = TextEditingController(text: currentName);
    final emailController = TextEditingController(text: currentEmail);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 40),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Edit Profile', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
            const SizedBox(height: 24),
            CustomTextField(controller: nameController, label: 'Full Name'),
            const SizedBox(height: 16),
            CustomTextField(controller: emailController, label: 'Email Address', keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                ref.read(authNotifierProvider.notifier).updateProfile(
                  nameController.text.trim(),
                  emailController.text.trim(),
                );
                Navigator.pop(context);
              },
              child: const Text('SAVE CHANGES'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider);
    final user = authState.user;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: colorScheme.surface,
        surfaceTintColor: colorScheme.surface,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(40)),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 56,
                    backgroundColor: colorScheme.primaryContainer,
                    child: Text(
                      user?.name.substring(0, 1).toUpperCase() ?? 'U',
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: colorScheme.onPrimaryContainer),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    user?.name ?? 'User Name',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: colorScheme.onSurface),
                  ),
                  Text(
                    user?.email ?? 'user@example.com',
                    style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      user?.role.name.toUpperCase() ?? 'VISITOR',
                      style: TextStyle(color: colorScheme.primary, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionLabel(context, 'ACCOUNT'),
                  _buildSectionContainer(
                    context,
                    children: [
                      _buildProfileItem(context, 'Edit Profile', Icons.person_outline_rounded, () {
                        if (user != null) _showEditProfile(context, ref, user.name, user.email);
                      }),
                      _buildDivider(context),
                      if (user?.role == UserRole.visitor) ...[
                        _buildProfileItem(context, 'My Registrations', Icons.confirmation_number_outlined, () => context.push('/my-registrations')),
                        _buildDivider(context),
                        _buildProfileItem(context, 'My Wishlist', Icons.favorite_border_rounded, () => context.push('/wishlist')),
                        _buildDivider(context),
                      ],
                      if (user?.role == UserRole.exhibitor) ...[
                        _buildProfileItem(context, 'Exhibitor Portal', Icons.dashboard_customize_rounded, () => context.go('/')),
                        _buildDivider(context),
                      ],
                      if (user?.role == UserRole.admin) ...[
                        _buildProfileItem(context, 'Admin Console', Icons.admin_panel_settings_outlined, () => context.go('/')),
                        _buildDivider(context),
                      ],
                      _buildProfileItem(context, 'Notifications', Icons.notifications_none_rounded, () => context.push('/notifications')),
                    ]
                  ),
                  const SizedBox(height: 24),
                  _buildSectionLabel(context, 'PREFERENCES'),
                  _buildSectionContainer(
                    context,
                    children: [
                      _buildProfileItem(context, 'Settings', Icons.settings_outlined, () => context.push('/settings')),
                      _buildDivider(context),
                      _buildProfileItem(context, 'Help & Support', Icons.help_outline_rounded, () => _showHelpSupport(context)),
                    ]
                  ),
                  const SizedBox(height: 32),
                  _buildSectionContainer(
                    context,
                    children: [
                      _buildProfileItem(
                        context, 
                        'Sign Out', 
                        Icons.power_settings_new_rounded, 
                        () => _showLogoutDialog(context, ref),
                        textColor: colorScheme.error,
                        hideArrow: true,
                      ),
                    ]
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to log out of your account?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('CANCEL')),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(authNotifierProvider.notifier).logout();
            }, 
            child: Text('LOGOUT', style: TextStyle(color: Theme.of(context).colorScheme.error))
          ),
        ],
      ),
    );
  }

  void _showHelpSupport(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: colorScheme.outlineVariant, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 24),
            Text('Help & Support', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: colorScheme.onSurface)),
            const SizedBox(height: 32),
            _buildSupportItem(context, Icons.mail_outline_rounded, 'Email Support', 'support@expoconnect.com'),
            _buildSupportItem(context, Icons.phone_in_talk_outlined, 'Call Helpline', '+1 800 123 4567'),
            _buildSupportItem(context, Icons.description_outlined, 'FAQs', 'Read our frequently asked questions'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('CLOSE'),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportItem(BuildContext context, IconData icon, String title, String sub) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(icon, color: colorScheme.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(sub),
      onTap: () {},
    );
  }

  Widget _buildSectionLabel(BuildContext context, String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, bottom: 8),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Widget _buildSectionContainer(BuildContext context, {required List<Widget> children}) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Material(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        child: Column(children: children),
      ),
    );
  }
  
  Widget _buildDivider(BuildContext context) {
    return Divider(height: 1, color: Theme.of(context).colorScheme.outlineVariant, indent: 60);
  }

  Widget _buildProfileItem(
    BuildContext context, 
    String title, 
    IconData icon, 
    VoidCallback onTap, 
    {Color? textColor, bool hideArrow = false}
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (textColor ?? colorScheme.primary).withOpacity(0.1), 
          borderRadius: BorderRadius.circular(10)
        ),
        child: Icon(icon, color: textColor ?? colorScheme.primary, size: 22),
      ),
      title: Text(title, style: TextStyle(color: textColor ?? colorScheme.onSurface, fontWeight: FontWeight.w600)),
      trailing: hideArrow ? null : Icon(Icons.arrow_forward_ios, size: 14, color: colorScheme.onSurfaceVariant.withOpacity(0.5)),
    );
  }
}
