import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/features/authentication/presentation/screens/splash_screen.dart';
import 'package:callguard/features/authentication/presentation/screens/auth_screen.dart';
import 'package:callguard/features/authentication/presentation/screens/onboarding_screen.dart';
import 'package:callguard/features/authentication/presentation/screens/phone_auth_screen.dart';
import 'package:callguard/features/search/presentation/screens/search_screen.dart';
import 'package:callguard/features/caller/presentation/screens/caller_detail_screen.dart';
import 'package:callguard/features/spam/presentation/screens/report_screen.dart';
import 'package:callguard/features/profile/presentation/screens/profile_screen.dart';
import 'package:callguard/features/settings/presentation/screens/settings_screen.dart';
import 'package:callguard/features/contacts/presentation/screens/contacts_screen.dart';
import 'package:callguard/features/admin/presentation/screens/admin_dashboard_screen.dart';
import 'package:callguard/features/history/presentation/screens/history_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final goRouterProvider = Provider<GoRouter>((ref) {
  return _createRouter();
});

GoRouter _createRouter() {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        path: '/splash',
        pageBuilder: (context, state) => _fadeTransition(
          const SplashScreen(),
          state,
        ),
      ),
      GoRoute(
        path: '/onboarding',
        pageBuilder: (context, state) => _slideTransition(
          const OnboardingScreen(),
          state,
        ),
      ),
      GoRoute(
        path: '/auth',
        pageBuilder: (context, state) => _fadeTransition(
          const AuthScreen(),
          state,
        ),
      ),
      GoRoute(
        path: '/auth/phone',
        pageBuilder: (context, state) => _slideTransition(
          PhoneAuthScreen(
            phoneNumber: state.extra is Map
                ? (state.extra as Map)['phoneNumber'] as String? ?? ''
                : '',
          ),
          state,
        ),
      ),
      GoRoute(
        path: '/',
        pageBuilder: (context, state) => _fadeTransition(
          const SearchScreen(),
          state,
        ),
      ),
      GoRoute(
        path: '/caller/:phoneNumber',
        pageBuilder: (context, state) => _slideTransition(
          CallerDetailScreen(
            phoneNumber: state.pathParameters['phoneNumber']!,
          ),
          state,
        ),
      ),
      GoRoute(
        path: '/report/:phoneNumber',
        pageBuilder: (context, state) => _slideTransition(
          ReportScreen(
            phoneNumber: state.pathParameters['phoneNumber']!,
          ),
          state,
        ),
      ),
      GoRoute(
        path: '/profile',
        pageBuilder: (context, state) => _slideTransition(
          const ProfileScreen(),
          state,
        ),
      ),
      GoRoute(
        path: '/settings',
        pageBuilder: (context, state) => _slideTransition(
          const SettingsScreen(),
          state,
        ),
      ),
      GoRoute(
        path: '/history',
        pageBuilder: (context, state) => _slideTransition(
          const HistoryScreen(),
          state,
        ),
      ),
      GoRoute(
        path: '/contacts',
        pageBuilder: (context, state) => _slideTransition(
          const ContactsScreen(),
          state,
        ),
      ),
      GoRoute(
        path: '/admin',
        pageBuilder: (context, state) => _slideTransition(
          const AdminDashboardScreen(),
          state,
        ),
      ),
    ],
  );
}

CustomTransitionPage _fadeTransition(Widget child, GoRouterState state) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
    transitionDuration: const Duration(milliseconds: 350),
  );
}

CustomTransitionPage _slideTransition(Widget child, GoRouterState state) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.3, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        )),
        child: child,
      );
    },
    transitionDuration: const Duration(milliseconds: 300),
  );
}
