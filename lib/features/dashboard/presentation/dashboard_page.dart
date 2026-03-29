import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _WelcomeHeader(),
          const SizedBox(height: 24),
          const _NetWorthSection(),
          const SizedBox(height: 24),
          Text(
            'Asset Allocation',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          const _MetricsGrid(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _WelcomeHeader extends StatelessWidget {
  const _WelcomeHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Financial Overview',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w900,
                color: const Color(0xFF0F172A),
              ),
        ),
        Text(
          'Track your wealth and liabilities in one place',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF64748B),
              ),
        ),
      ],
    );
  }
}

class _NetWorthSection extends ConsumerWidget {
  const _NetWorthSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fds = ref.watch(fdListProvider).asData?.value ?? const <FdMasterData>[];
    final rds = ref.watch(rdListProvider).asData?.value ?? const <RdMasterData>[];
    final loans = ref.watch(loanListProvider).asData?.value ?? const <LoanMasterData>[];
    final bonds = ref.watch(bondListProvider).asData?.value ?? const <BondMasterData>[];
    final equity = ref.watch(equityListProvider).asData?.value ?? const <EquityHoldingData>[];
    final epf = ref.watch(epfListProvider).asData?.value ?? const <EpfAccountData>[];
    final ppf = ref.watch(ppfListProvider).asData?.value ?? const <PpfAccountData>[];
    final assets = ref.watch(physicalAssetListProvider).asData?.value ?? const <PhysicalAsset>[];

    final currency = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);

    final fdValue = fds.fold<double>(0, (sum, x) => sum + x.principal);
    final rdValue = rds.fold<double>(0, (sum, x) => sum + (x.monthlyAmount * x.paidMonths));
    final loanLiability = loans.fold<double>(0, (sum, x) => sum + x.outstandingPrincipal);
    final bondValue = bonds.fold<double>(0, (sum, x) => sum + x.principal);
    final equityValue = equity.fold<double>(0, (sum, x) => sum + x.currentValue);
    final epfValue = epf.fold<double>(0, (sum, x) => sum + x.balance);
    final ppfValue = ppf.fold<double>(0, (sum, x) => sum + x.balance);
    final physicalValue = assets.fold<double>(0, (sum, x) => sum + x.currentValue);

    final totalAssets = fdValue + rdValue + bondValue + equityValue + epfValue + ppfValue + physicalValue;
    final totalLiabilities = loanLiability;
    final netWorth = totalAssets - totalLiabilities;

    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [theme.colorScheme.primary, theme.colorScheme.primary.withValues(alpha: 0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TOTAL NET WORTH',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            currency.format(netWorth),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _MiniBalance(
                label: 'Assets',
                value: currency.format(totalAssets),
                icon: Icons.arrow_upward_rounded,
                color: Colors.greenAccent,
              ),
              const SizedBox(width: 24),
              _MiniBalance(
                label: 'Liabilities',
                value: currency.format(totalLiabilities),
                icon: Icons.arrow_downward_rounded,
                color: Colors.orangeAccent,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniBalance extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _MiniBalance({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _MetricsGrid extends ConsumerWidget {
  const _MetricsGrid();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fds = ref.watch(fdListProvider).asData?.value ?? const <FdMasterData>[];
    final rds = ref.watch(rdListProvider).asData?.value ?? const <RdMasterData>[];
    final bonds = ref.watch(bondListProvider).asData?.value ?? const <BondMasterData>[];
    final equity = ref.watch(equityListProvider).asData?.value ?? const <EquityHoldingData>[];
    final epf = ref.watch(epfListProvider).asData?.value ?? const <EpfAccountData>[];
    final ppf = ref.watch(ppfListProvider).asData?.value ?? const <PpfAccountData>[];
    final assets = ref.watch(physicalAssetListProvider).asData?.value ?? const <PhysicalAsset>[];

    final currency = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);

    final fdValue = fds.fold<double>(0, (sum, x) => sum + x.principal);
    final rdValue = rds.fold<double>(0, (sum, x) => sum + (x.monthlyAmount * x.paidMonths));
    final bondValue = bonds.fold<double>(0, (sum, x) => sum + x.principal);
    final equityValue = equity.fold<double>(0, (sum, x) => sum + x.currentValue);
    final epfPpfValue = epf.fold<double>(0, (sum, x) => sum + x.balance) +
                       ppf.fold<double>(0, (sum, x) => sum + x.balance);
    final physicalValue = assets.fold<double>(0, (sum, x) => sum + x.currentValue);

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1.1,
      children: [
        _MetricCard(
          title: 'Fixed Deposits',
          value: currency.format(fdValue),
          icon: Icons.account_balance_rounded,
          color: Colors.blue,
        ),
        _MetricCard(
          title: 'RD Tracker',
          value: currency.format(rdValue),
          icon: Icons.calendar_month_rounded,
          color: Colors.orange,
        ),
        _MetricCard(
          title: 'Equity & MF',
          value: currency.format(equityValue),
          icon: Icons.trending_up_rounded,
          color: Colors.green,
        ),
        _MetricCard(
          title: 'EPF & PPF',
          value: currency.format(epfPpfValue),
          icon: Icons.savings_rounded,
          color: Colors.purple,
        ),
        _MetricCard(
          title: 'Bonds',
          value: currency.format(bondValue),
          icon: Icons.apartment_rounded,
          color: Colors.teal,
        ),
        _MetricCard(
          title: 'Physical Assets',
          value: currency.format(physicalValue),
          icon: Icons.diamond_rounded,
          color: Colors.pink,
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
