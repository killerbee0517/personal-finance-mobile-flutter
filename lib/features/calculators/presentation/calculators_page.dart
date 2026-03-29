import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CalculatorsPage extends StatelessWidget {
  const CalculatorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
            ),
          ),
          child: Text(
            'Calculators',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 14),
        _CalcTile(
          title: 'FD Calculator',
          subtitle: 'Fixed deposit maturity and returns',
          icon: Icons.account_balance,
          onTap: () => context.push('/calculators/fd'),
        ),
        _CalcTile(
          title: 'RD Calculator',
          subtitle: 'Recurring deposit maturity projection',
          icon: Icons.calendar_month,
          onTap: () => context.push('/calculators/rd'),
        ),
        _CalcTile(
          title: 'SIP Calculator',
          subtitle: 'Mutual fund SIP future value',
          icon: Icons.trending_up,
          onTap: () => context.push('/calculators/sip'),
        ),
        _CalcTile(
          title: 'SWP Calculator',
          subtitle: 'Systematic withdrawal projection',
          icon: Icons.money_off,
          onTap: () => context.push('/calculators/swp'),
        ),
      ],
    );
  }
}

class _CalcTile extends StatelessWidget {
  const _CalcTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        leading: Container(
          height: 38,
          width: 38,
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: theme.colorScheme.primary),
        ),
        title: Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(subtitle, style: theme.textTheme.bodySmall),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
