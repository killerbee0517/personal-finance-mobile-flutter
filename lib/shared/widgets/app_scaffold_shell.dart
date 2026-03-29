import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/navigation_keys.dart';
import '../../core/auth/auth_providers.dart';

class AppScaffoldShell extends ConsumerStatefulWidget {
  const AppScaffoldShell({super.key, required this.child});

  final Widget child;

  static const _items = [
    ('/dashboard', 'Dashboard', Icons.dashboard_rounded),
    ('/deposits', 'FD Tracker', Icons.account_balance_rounded),
    ('/rd', 'RD Tracker', Icons.calendar_month_rounded),
    ('/loans', 'Loan Tracker', Icons.request_quote_rounded),
    ('/bonds', 'Corporate Bonds', Icons.apartment_rounded),
    ('/equity-mf', 'Equity & MF', Icons.trending_up_rounded),
    ('/epf', 'EPF', Icons.savings_rounded),
    ('/ppf', 'PPF', Icons.lock_clock_rounded),
    ('/insurance', 'Insurance', Icons.shield_rounded),
    ('/physical-assets', 'Physical Assets', Icons.diamond_rounded),
    ('/certificates', 'Certificates', Icons.badge_rounded),
    ('/calendar', 'Calendar', Icons.calendar_today_rounded),
    ('/incentives', 'Incentive Tracker', Icons.card_giftcard_rounded),
    ('/alerts', 'Alerts Center', Icons.notifications_rounded),
    ('/calculators', 'Calculators', Icons.calculate_rounded),
    ('/family', 'Family', Icons.groups_rounded),
    ('/profile', 'Profile', Icons.person_rounded),
    ('/settings', 'Settings', Icons.settings_rounded),
  ];

  @override
  ConsumerState<AppScaffoldShell> createState() => _AppScaffoldShellState();
}

class _AppScaffoldShellState extends ConsumerState<AppScaffoldShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _navigating = false;

  String _titleForLocation(String location) {
    for (final item in AppScaffoldShell._items) {
      if (location.startsWith(item.$1)) return item.$2;
    }
    return 'Personal Finance';
  }

  Future<void> _navigateFromDrawer(
    BuildContext context,
    String targetPath,
    bool alreadySelected,
  ) async {
    if (_navigating) return;
    _navigating = true;
    final router = GoRouter.of(context);
    closeTransientRoutes();

    // 3) Ensure drawer itself is closed.
    _scaffoldKey.currentState?.closeDrawer();

    // Let close animations settle before route switch.
    await Future<void>.delayed(const Duration(milliseconds: 180));
    if (!mounted) return;
    if (!alreadySelected) {
      router.go(targetPath);
    }
    // Clean any transient routes that might have been left attached.
    await Future<void>.delayed(const Duration(milliseconds: 80));
    closeTransientRoutes();
    _navigating = false;
  }

  @override
  Widget build(BuildContext context) {
    final shell = widget;
    final location = GoRouterState.of(context).uri.toString();
    final auth = ref.watch(authControllerProvider);
    final theme = Theme.of(context);

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text(_titleForLocation(location)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer.withValues(
                    alpha: 0.5,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  auth.currentUser?.role == 'demo'
                      ? 'demo'
                      : (auth.currentUser?.label ?? ''),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () async {
              await ref.read(authControllerProvider).signOut();
              if (!context.mounted) return;
              context.go('/login');
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      drawer: Drawer(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    theme.colorScheme.primary,
                    theme.colorScheme.primary.withBlue(200),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.account_balance_wallet_rounded,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Personal Finance',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Wealth Tracker',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                children: AppScaffoldShell._items.map((item) {
                  final selected = location.startsWith(item.$1);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: ListTile(
                      selected: selected,
                      selectedTileColor: theme.colorScheme.primaryContainer,
                      selectedColor: theme.colorScheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      leading: Icon(item.$3),
                      title: Text(
                        item.$2,
                        style: TextStyle(
                          fontWeight: selected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      onTap: () =>
                          _navigateFromDrawer(context, item.$1, selected),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Padding(padding: const EdgeInsets.all(16), child: shell.child),
      ),
    );
  }
}
