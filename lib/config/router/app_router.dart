import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/constants/user_role.dart';
import '../../features/authentication/presentation/providers/auth_notifier.dart';
import '../../features/authentication/presentation/screens/login_screen.dart';
import '../../features/authentication/presentation/screens/register_screen.dart';
import '../../features/authentication/presentation/screens/forgot_password_screen.dart';
import '../../features/authentication/presentation/screens/splash_screen.dart';
import '../../features/events/presentation/screens/visitor_dashboard_screen.dart';
import '../../features/events/presentation/screens/expo_details_screen.dart';
import '../../features/exhibitor/presentation/screens/exhibitor_dashboard_screen.dart';
import '../../features/exhibitor/presentation/screens/scan_lead_screen.dart';
import '../../features/exhibitor/presentation/screens/leads_list_screen.dart';
import '../../features/exhibitor/presentation/screens/lead_analytics_screen.dart';
import '../../features/staff/presentation/screens/staff_dashboard_screen.dart';
import '../../features/staff/presentation/screens/staff_enroll_screen.dart';
import '../../features/staff/presentation/screens/verify_entry_screen.dart';
import '../../features/staff/presentation/screens/entry_logs_screen.dart';
import '../../features/admin/presentation/screens/admin_dashboard_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/profile/presentation/screens/settings_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/admin/presentation/screens/add_expo_screen.dart';
import '../../features/admin/presentation/screens/user_management_screen.dart';
import '../../features/admin/presentation/screens/audit_feed_screen.dart';
import '../../features/admin/presentation/screens/system_logs_screen.dart';
import '../../features/admin/presentation/screens/enrollment_requests_screen.dart';
import '../../features/admin/presentation/screens/staff_approvals_screen.dart';
import '../../features/events/presentation/screens/registration_history_screen.dart';
import '../../features/events/presentation/screens/wishlist_screen.dart';
import '../../features/profile/presentation/screens/settings_screen.dart';
import '../../features/exhibitor/presentation/screens/edit_company_profile_screen.dart';
import '../../features/exhibitor/presentation/screens/product_catalog_screen.dart';
import '../../features/exhibitor/presentation/screens/enroll_expo_screen.dart';
import '../../features/admin/presentation/screens/enrollment_requests_screen.dart';
import '../../features/visitor/presentation/screens/exhibitor_profile_view_screen.dart';
import '../../features/exhibitor/data/models/company_model.dart';

part 'app_router.g.dart';

@riverpod
GoRouter router(RouterRef ref) {
  final authState = ref.watch(authNotifierProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final status = authState.status;
      final path = state.matchedLocation;
      final isLoggingIn = path == '/login' || path == '/register' || path == '/forgot-password';
      
      // While checking auth state, don't redirect (stay on splash)
      if (status == AuthStatus.initial || status == AuthStatus.loading) {
        return null; 
      }

      if (status != AuthStatus.authenticated) {
        return isLoggingIn ? null : '/login';
      }

      if (isLoggingIn) {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) {
          if (authState.status == AuthStatus.initial || authState.status == AuthStatus.loading) {
            return const SplashScreen();
          }

          if (authState.user?.role == UserRole.admin) {
            return const AdminDashboardScreen();
          }
          if (authState.user?.role == UserRole.exhibitor) {
            return const ExhibitorDashboardScreen();
          }
          if (authState.user?.role == UserRole.staff) {
            return const StaffDashboardScreen();
          }
          // Default to Visitor Dashboard
          return const VisitorDashboardScreen();
        },
      ),
      GoRoute(
        path: '/expo/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ExpoDetailsScreen(id: id);
        },
      ),
      // Exhibitor routes
      GoRoute(
        path: '/scan',
        builder: (context, state) => const ScanLeadScreen(),
      ),
      GoRoute(
        path: '/leads',
        builder: (context, state) => const LeadsListScreen(),
      ),
      GoRoute(
        path: '/lead-analytics',
        builder: (context, state) => const LeadAnalyticsScreen(),
      ),
      // Staff routes
      GoRoute(
        path: '/verify-entry',
        builder: (context, state) => const VerifyEntryScreen(),
      ),
      GoRoute(
        path: '/entry-logs',
        builder: (context, state) => const EntryLogsScreen(),
      ),
      GoRoute(
        path: '/staff-enroll',
        builder: (context, state) => const StaffEnrollScreen(),
      ),
      // Common routes
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/my-registrations',
        builder: (context, state) => const RegistrationHistoryScreen(),
      ),
      GoRoute(
        path: '/wishlist',
        builder: (context, state) => const WishlistScreen(),
      ),
      GoRoute(
        path: '/add-expo',
        builder: (context, state) => const AddExpoScreen(),
      ),
      GoRoute(
        path: '/user-management',
        builder: (context, state) => const UserManagementScreen(),
      ),
      GoRoute(
        path: '/audit-feed',
        builder: (context, state) => const AuditFeedScreen(),
      ),
      GoRoute(
        path: '/system-logs',
        builder: (context, state) => const SystemLogsScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/edit-company-profile',
        builder: (context, state) {
          final company = state.extra as CompanyModel;
          return EditCompanyProfileScreen(company: company);
        },
      ),
      GoRoute(
        path: '/product-catalog',
        builder: (context, state) => const ProductCatalogScreen(),
      ),
      GoRoute(
        path: '/enroll-expo',
        builder: (context, state) => const EnrollExpoScreen(),
      ),
      GoRoute(
        path: '/enrollment-approvals',
        builder: (context, state) => const EnrollmentRequestsScreen(),
      ),
      GoRoute(
        path: '/staff-approvals',
        builder: (context, state) => const StaffApprovalsScreen(),
      ),
      GoRoute(
        path: '/exhibitor-profile/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ExhibitorProfileViewScreen(companyId: id);
        },
      ),
    ],
  );
}
