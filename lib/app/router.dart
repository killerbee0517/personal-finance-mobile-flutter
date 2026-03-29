import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/auth/auth_providers.dart';
import '../features/alerts/presentation/alerts_page.dart';
import '../features/auth/presentation/login_page.dart';
import '../features/calculators/presentation/calculators_page.dart';
import '../features/calculators/presentation/pages/calculator_detail_pages.dart';
import '../features/dashboard/presentation/dashboard_page.dart';
import '../features/deposits/presentation/deposits_page.dart';
import '../features/modules/presentation/module_pages.dart';
import '../features/settings/presentation/settings_page.dart';
import '../shared/widgets/app_scaffold_shell.dart';
import 'navigation_keys.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final auth = ref.read(authControllerProvider);

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/boot',
    refreshListenable: auth,
    redirect: (context, state) {
      final initialized = auth.initialized;
      final loggedIn = auth.currentUser != null;
      final onLogin = state.matchedLocation == '/login';
      final onBoot = state.matchedLocation == '/boot';

      if (!initialized) return onBoot ? null : '/boot';
      if (!loggedIn) return onLogin ? null : '/login';
      if (onLogin || onBoot) return '/dashboard';
      return null;
    },
    routes: [
      GoRoute(path: '/boot', builder: (_, _) => const BootPage()),
      GoRoute(path: '/login', builder: (_, _) => const LoginPage()),
      ShellRoute(
        navigatorKey: shellNavigatorKey,
        builder: (context, state, child) => AppScaffoldShell(child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: DashboardPage()),
          ),
          GoRoute(
            path: '/deposits',
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: DepositsPage()),
          ),
          GoRoute(
            path: '/rd',
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: RdTrackerPage()),
          ),
          GoRoute(
            path: '/loans',
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: LoanTrackerPage()),
          ),
          GoRoute(
            path: '/bonds',
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: CorporateBondsPage()),
          ),
          GoRoute(
            path: '/equity-mf',
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: EquityMfPage()),
          ),
          GoRoute(
            path: '/epf',
            pageBuilder: (_, _) => const NoTransitionPage(child: EpfPage()),
          ),
          GoRoute(
            path: '/ppf',
            pageBuilder: (_, _) => const NoTransitionPage(child: PpfPage()),
          ),
          GoRoute(
            path: '/insurance',
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: InsurancePage()),
          ),
          GoRoute(
            path: '/physical-assets',
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: PhysicalAssetsPage()),
          ),
          GoRoute(
            path: '/certificates',
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: CertificatesPage()),
          ),
          GoRoute(
            path: '/calendar',
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: CalendarPage()),
          ),
          GoRoute(
            path: '/incentives',
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: IncentiveTrackerPage()),
          ),
          GoRoute(
            path: '/alerts',
            pageBuilder: (_, _) => const NoTransitionPage(child: AlertsPage()),
          ),
          GoRoute(
            path: '/family',
            pageBuilder: (_, _) => const NoTransitionPage(child: FamilyPage()),
          ),
          GoRoute(
            path: '/profile',
            pageBuilder: (_, _) => const NoTransitionPage(child: ProfilePage()),
          ),
          GoRoute(
            path: '/settings',
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: SettingsPage()),
          ),
          GoRoute(
            path: '/calculators',
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: CalculatorsPage()),
            routes: [
              GoRoute(path: 'fd', builder: (_, _) => const FdCalculatorPage()),
              GoRoute(path: 'rd', builder: (_, _) => const RdCalculatorPage()),
              GoRoute(
                path: 'sip',
                builder: (_, _) => const SipCalculatorPage(),
              ),
              GoRoute(
                path: 'swp',
                builder: (_, _) => const SwpCalculatorPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
