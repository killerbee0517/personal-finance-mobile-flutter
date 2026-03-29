import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/auth/auth_providers.dart';

class RdTrackerPage extends ConsumerWidget {
  const RdTrackerPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(rdListProvider);
    final money = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '\u20B9',
      decimalDigits: 0,
    );
    return _DataPage(
      title: 'RD Tracker',
      actionLabel: 'Add RD',
      onAdd: () => _showAddRd(context, ref),
      child: list.when(
        data: (items) => _ListCards(
          cards: items
              .map(
                (x) => _SimpleCardData(
                  '${x.bankName} | ${x.rdNumber}',
                  'Maturity: ${x.maturityDate}',
                  money.format(x.monthlyAmount),
                  details: [
                    'Owner: ${x.ownerName}',
                    'Start: ${x.startDate}',
                    'Rate: ${x.interestRate.toStringAsFixed(2)}%',
                    'Progress: ${x.paidMonths}/${x.totalMonths}',
                  ],
                  onEdit: () => _showAddRd(context, ref, existing: x),
                  onDelete: () => ref.read(appDatabaseProvider).deleteRd(x.id),
                ),
              )
              .toList(),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _ErrorCard(error: '$e'),
      ),
    );
  }
}

class LoanTrackerPage extends ConsumerWidget {
  const LoanTrackerPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(loanListProvider);
    final money = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '\u20B9',
      decimalDigits: 0,
    );
    return _DataPage(
      title: 'Loan Tracker',
      actionLabel: 'Add Loan',
      onAdd: () => _showAddLoan(context, ref),
      child: list.when(
        data: (items) => _ListCards(
          cards: items
              .map(
                (x) => _SimpleCardData(
                  '${x.bankName} | ${x.loanType}',
                  'Due: ${x.endDate}',
                  money.format(x.outstandingPrincipal),
                  details: [
                    'Holder: ${x.holderName}',
                    'Account: ${x.accountNumber}',
                    'Start: ${x.startDate}',
                    'Rate: ${x.interestRate.toStringAsFixed(2)}%',
                  ],
                  onEdit: () => _showAddLoan(context, ref, existing: x),
                  onDelete: () =>
                      ref.read(appDatabaseProvider).deleteLoan(x.id),
                ),
              )
              .toList(),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _ErrorCard(error: '$e'),
      ),
    );
  }
}

class CorporateBondsPage extends ConsumerWidget {
  const CorporateBondsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(bondListProvider);
    final money = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '\u20B9',
      decimalDigits: 0,
    );
    return _DataPage(
      title: 'Corporate Bonds',
      actionLabel: 'Add Bond',
      onAdd: () => _showAddBond(context, ref),
      child: list.when(
        data: (items) => _ListCards(
          cards: items
              .map(
                (x) => _SimpleCardData(
                  '${x.issuerName} | ${x.instrumentName}',
                  'Maturity: ${x.maturityDate}',
                  money.format(x.principal),
                  details: [
                    'Owner: ${x.ownerName}',
                    'Start: ${x.startDate}',
                    'Coupon: ${x.couponRate.toStringAsFixed(2)}%',
                    'Payout: ${x.payoutFrequency}',
                  ],
                  onEdit: () => _showAddBond(context, ref, existing: x),
                  onDelete: () =>
                      ref.read(appDatabaseProvider).deleteBond(x.id),
                ),
              )
              .toList(),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _ErrorCard(error: '$e'),
      ),
    );
  }
}

class EquityMfPage extends ConsumerWidget {
  const EquityMfPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(equityListProvider);
    final money = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '\u20B9',
      decimalDigits: 0,
    );
    return _DataPage(
      title: 'Equity & MF',
      actionLabel: 'Add Holding',
      onAdd: () => _showAddEquity(context, ref),
      child: list.when(
        data: (items) => _ListCards(
          cards: items
              .map(
                (x) => _SimpleCardData(
                  '${x.instrumentName} (${x.instrumentType})',
                  'Qty: ${x.qty.toStringAsFixed(2)}',
                  money.format(x.currentValue),
                  details: [
                    'Owner: ${x.ownerName}',
                    'Invested: ${money.format(x.investedAmount)}',
                    'As of: ${x.asOfDate}',
                  ],
                  onEdit: () => _showAddEquity(context, ref, existing: x),
                  onDelete: () =>
                      ref.read(appDatabaseProvider).deleteEquity(x.id),
                ),
              )
              .toList(),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _ErrorCard(error: '$e'),
      ),
    );
  }
}

class EpfPage extends ConsumerWidget {
  const EpfPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(epfListProvider);
    final money = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '\u20B9',
      decimalDigits: 0,
    );
    return _DataPage(
      title: 'EPF Tracker',
      actionLabel: 'Add EPF Snapshot',
      onAdd: () => _showAddEpf(context, ref),
      child: list.when(
        data: (items) => _ListCards(
          cards: items
              .map(
                (x) => _SimpleCardData(
                  'UAN: ${x.uan}',
                  'As of: ${x.asOfDate}',
                  money.format(x.balance),
                  details: ['Owner: ${x.ownerName}'],
                  onEdit: () => _showAddEpf(context, ref, existing: x),
                  onDelete: () => ref.read(appDatabaseProvider).deleteEpf(x.id),
                ),
              )
              .toList(),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _ErrorCard(error: '$e'),
      ),
    );
  }
}

class PpfPage extends ConsumerWidget {
  const PpfPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(ppfListProvider);
    final money = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '\u20B9',
      decimalDigits: 0,
    );
    return _DataPage(
      title: 'PPF Tracker',
      actionLabel: 'Add PPF Snapshot',
      onAdd: () => _showAddPpf(context, ref),
      child: list.when(
        data: (items) => _ListCards(
          cards: items
              .map(
                (x) => _SimpleCardData(
                  'A/c: ${x.accountNumber}',
                  'Maturity: ${x.maturityDate}',
                  money.format(x.balance),
                  details: ['Owner: ${x.ownerName}', 'As of: ${x.asOfDate}'],
                  onEdit: () => _showAddPpf(context, ref, existing: x),
                  onDelete: () => ref.read(appDatabaseProvider).deletePpf(x.id),
                ),
              )
              .toList(),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _ErrorCard(error: '$e'),
      ),
    );
  }
}

class InsurancePage extends ConsumerWidget {
  const InsurancePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(insuranceListProvider);
    final money = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '\u20B9',
      decimalDigits: 0,
    );
    return _DataPage(
      title: 'Insurance Tracker',
      actionLabel: 'Add Policy',
      onAdd: () => _showAddInsurance(context, ref),
      child: list.when(
        data: (items) => _ListCards(
          cards: items
              .map(
                (x) => _SimpleCardData(
                  '${x.policyType} | ${x.insurer}',
                  'Due: ${x.dueDate}',
                  money.format(x.premiumAmount),
                  details: [
                    'Owner: ${x.ownerName}',
                    'Policy: ${x.policyNumber}',
                    'Coverage: ${money.format(x.coverageAmount)}',
                  ],
                  onEdit: () => _showAddInsurance(context, ref, existing: x),
                  onDelete: () =>
                      ref.read(appDatabaseProvider).deleteInsurance(x.id),
                ),
              )
              .toList(),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _ErrorCard(error: '$e'),
      ),
    );
  }
}

class PhysicalAssetsPage extends ConsumerWidget {
  const PhysicalAssetsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(physicalAssetListProvider);
    final money = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '\u20B9',
      decimalDigits: 0,
    );
    return _DataPage(
      title: 'Physical Assets',
      actionLabel: 'Add Asset',
      onAdd: () => _showAddPhysicalAsset(context, ref),
      child: list.when(
        data: (items) => _ListCards(
          cards: items
              .map(
                (x) => _SimpleCardData(
                  '${x.assetType} (${x.quantity})',
                  'Bought: ${x.purchaseDate}',
                  money.format(x.currentValue),
                  details: [
                    'Owner: ${x.ownerName}',
                    'Purchase rate: ${money.format(x.purchaseRate)}',
                  ],
                  onEdit: () =>
                      _showAddPhysicalAsset(context, ref, existing: x),
                  onDelete: () =>
                      ref.read(appDatabaseProvider).deletePhysicalAsset(x.id),
                ),
              )
              .toList(),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _ErrorCard(error: '$e'),
      ),
    );
  }
}

class CertificatesPage extends ConsumerWidget {
  const CertificatesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fds = ref.watch(fdListProvider);
    return _DataPage(
      title: 'Certificates',
      actionLabel: 'Refresh',
      onAdd: () {},
      child: fds.when(
        data: (items) => _ListCards(
          cards: items
              .map(
                (x) => _SimpleCardData(
                  '${x.bankName} | ${x.fdNumber}',
                  'Certificate status from notes',
                  x.notes ?? 'Pending/Not set',
                ),
              )
              .toList(),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _ErrorCard(error: '$e'),
      ),
    );
  }
}

class CalendarPage extends ConsumerStatefulWidget {
  const CalendarPage({super.key});

  @override
  ConsumerState<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends ConsumerState<CalendarPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay = DateTime.now();
  CalendarFormat _calendarFormat = CalendarFormat.month;

  List<UpcomingEvent> _eventsForDay(DateTime day, List<UpcomingEvent> events) {
    return events.where((e) {
      final d = DateTime.tryParse(e.date);
      if (d == null) return false;
      return d.year == day.year && d.month == day.month && d.day == day.day;
    }).toList();
  }

  IconData _iconForType(String type) {
    if (type.contains('fd')) return Icons.account_balance_rounded;
    if (type.contains('rd')) return Icons.calendar_month_rounded;
    if (type.contains('loan')) return Icons.request_quote_rounded;
    if (type.contains('insurance')) return Icons.shield_rounded;
    if (type.contains('incentive')) return Icons.card_giftcard_rounded;
    return Icons.event_note_rounded;
  }

  Color _colorForType(BuildContext context, String type) {
    if (type.contains('loan')) return Colors.red.shade400;
    if (type.contains('insurance')) return Colors.orange.shade500;
    if (type.contains('incentive')) return Colors.purple.shade400;
    if (type.contains('reserved')) return Colors.amber.shade700;
    return Theme.of(context).colorScheme.primary;
  }

  @override
  Widget build(BuildContext context) {
    final events = ref.watch(upcomingEventsProvider);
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
            'Calendar',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 14),
        events.when(
          data: (items) {
            final selected = _selectedDay ?? DateTime.now();
            final selectedEvents = _eventsForDay(selected, items);
            return Column(
              children: [
                Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: TableCalendar<UpcomingEvent>(
                      firstDay: DateTime(DateTime.now().year - 3, 1, 1),
                      lastDay: DateTime(DateTime.now().year + 5, 12, 31),
                      focusedDay: _focusedDay,
                      selectedDayPredicate: (day) =>
                          isSameDay(_selectedDay, day),
                      calendarFormat: _calendarFormat,
                      availableCalendarFormats: const {
                        CalendarFormat.month: 'Month',
                        CalendarFormat.twoWeeks: '2 Weeks',
                      },
                      eventLoader: (day) => _eventsForDay(day, items),
                      daysOfWeekStyle: DaysOfWeekStyle(
                        weekdayStyle: theme.textTheme.labelMedium!.copyWith(
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.7,
                          ),
                          fontWeight: FontWeight.w600,
                        ),
                        weekendStyle: theme.textTheme.labelMedium!.copyWith(
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.7,
                          ),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      calendarStyle: CalendarStyle(
                        markerDecoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                        selectedDecoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                        todayDecoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          shape: BoxShape.circle,
                        ),
                        todayTextStyle: TextStyle(
                          color: theme.colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                        selectedTextStyle: TextStyle(
                          color: theme.colorScheme.onPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      headerStyle: HeaderStyle(
                        titleCentered: true,
                        formatButtonDecoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        formatButtonTextStyle: TextStyle(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                        titleTextStyle: theme.textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      calendarBuilders: CalendarBuilders(
                        markerBuilder: (context, date, dayEvents) {
                          if (dayEvents.isEmpty) return const SizedBox.shrink();
                          return Positioned(
                            bottom: 1,
                            child: Container(
                              width: 18,
                              height: 4,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                        },
                      ),
                      onDaySelected: (selectedDay, focusedDay) {
                        setState(() {
                          _selectedDay = selectedDay;
                          _focusedDay = focusedDay;
                        });
                      },
                      onPageChanged: (focusedDay) {
                        _focusedDay = focusedDay;
                      },
                      onFormatChanged: (format) {
                        setState(() {
                          _calendarFormat = format;
                        });
                      },
                    ),
                  ),
                ),
                Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Events on ${DateFormat('yyyy-MM-dd').format(selected)}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 8),
                        if (selectedEvents.isEmpty)
                          const Text('No events on selected date')
                        else
                          ...selectedEvents.map((e) {
                            final color = _colorForType(context, e.alertType);
                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: color.withValues(alpha: 0.09),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: color.withValues(alpha: 0.35),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    _iconForType(e.alertType),
                                    color: color,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      e.title,
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      DateFormat(
                                        'dd MMM',
                                      ).format(DateTime.parse(e.date)),
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                      ],
                    ),
                  ),
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Upcoming in 30 days',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 8),
                        if (items.isEmpty)
                          const Text('No upcoming events')
                        else
                          ...items.map((e) {
                            final color = _colorForType(context, e.alertType);
                            return ListTile(
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              leading: Icon(
                                _iconForType(e.alertType),
                                color: color,
                                size: 18,
                              ),
                              title: Text(
                                e.title,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(e.message),
                              trailing: Text(
                                DateFormat(
                                  'dd MMM',
                                ).format(DateTime.parse(e.date)),
                                style: theme.textTheme.labelMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            );
                          }),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => _ErrorCard(error: '$e'),
        ),
      ],
    );
  }
}

class IncentiveTrackerPage extends ConsumerWidget {
  const IncentiveTrackerPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(incentiveSyncProvider);
    final list = ref.watch(incentiveListProvider);
    final money = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '\u20B9',
      decimalDigits: 0,
    );
    return _DataPage(
      title: 'Incentive Tracker',
      actionLabel: 'Add Incentive',
      onAdd: () => _showAddIncentive(context, ref),
      child: list.when(
        data: (items) => _ListCards(
          cards: items
              .map(
                (x) => _SimpleCardData(
                  '${x.bankName} | ${x.status}',
                  'Expected: ${x.expectedDate}',
                  '${money.format(x.receivedAmount)} / ${money.format(x.expectedAmount)}',
                  details: [
                    'Pending: ${money.format((x.expectedAmount - x.receivedAmount).clamp(0, double.infinity))}',
                    if (x.receivedDate != null)
                      'Received date: ${x.receivedDate}',
                  ],
                  onEdit: () => _showAddIncentive(context, ref, existing: x),
                  onDelete: () =>
                      ref.read(appDatabaseProvider).deleteIncentive(x.id),
                ),
              )
              .toList(),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _ErrorCard(error: '$e'),
      ),
    );
  }
}

class FamilyPage extends ConsumerWidget {
  const FamilyPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(familyListProvider);
    return _DataPage(
      title: 'Family',
      actionLabel: 'Add Member',
      onAdd: () => _showAddFamily(context, ref),
      child: list.when(
        data: (items) => _ListCards(
          cards: items
              .map(
                (x) => _SimpleCardData(
                  x.name,
                  x.relation ?? '-',
                  x.notes ?? '',
                  onEdit: () => _showAddFamily(context, ref, existing: x),
                  onDelete: () =>
                      ref.read(appDatabaseProvider).deleteFamily(x.id),
                ),
              )
              .toList(),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _ErrorCard(error: '$e'),
      ),
    );
  }
}

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);
    final user = auth.currentUser;
    final theme = Theme.of(context);
    return ListView(
      children: [
        Text(
          'Profile',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Text(
                        (user?.username.isNotEmpty == true
                                ? user!.label[0]
                                : 'U')
                            .toUpperCase(),
                        style: TextStyle(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user?.label ?? 'User',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if ((user?.email ?? '').isNotEmpty)
                            Text(
                              user!.email!,
                              style: theme.textTheme.bodySmall,
                            ),
                          Text(
                            'Role: ${user?.role ?? 'user'}',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer.withValues(
                      alpha: 0.35,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.verified_user_outlined),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Account is active on this device. Data stays local and secure.',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _DataPage extends StatelessWidget {
  const _DataPage({
    required this.title,
    required this.actionLabel,
    required this.onAdd,
    required this.child,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAdd;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final narrow = MediaQuery.sizeOf(context).width < 430;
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
          child: narrow
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton.icon(
                        onPressed: onAdd,
                        icon: const Icon(Icons.add),
                        label: Text(actionLabel),
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: FilledButton.icon(
                        onPressed: onAdd,
                        icon: const Icon(Icons.add),
                        label: Text(
                          actionLabel,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
        ),
        const SizedBox(height: 14),
        child,
      ],
    );
  }
}

class _SimpleCardData {
  _SimpleCardData(
    this.title,
    this.subtitle,
    this.trailing, {
    this.details = const [],
    this.onDelete,
    this.onEdit,
  });
  final String title;
  final String subtitle;
  final String trailing;
  final List<String> details;
  final Future<int> Function()? onDelete;
  final VoidCallback? onEdit;
}

class _ListCards extends StatelessWidget {
  const _ListCards({required this.cards});

  final List<_SimpleCardData> cards;

  @override
  Widget build(BuildContext context) {
    if (cards.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Text('No records yet.'),
        ),
      );
    }
    return Column(
      children: cards
          .map(
            (c) => Dismissible(
              key: ValueKey('${c.title}-${c.subtitle}'),
              direction: c.onDelete == null
                  ? DismissDirection.none
                  : DismissDirection.endToStart,
              onDismissed: (_) => c.onDelete?.call(),
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                color: Colors.red,
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              child: Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  onTap: () => _showCardActions(context, c),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  title: Text(c.title),
                  subtitle: Text(c.subtitle),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        c.trailing,
                        textAlign: TextAlign.right,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Details',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

Future<void> _showCardActions(BuildContext context, _SimpleCardData c) async {
  await showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(c.title),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(c.subtitle),
            const SizedBox(height: 6),
            Text(
              c.trailing,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            if (c.details.isNotEmpty) ...[
              const SizedBox(height: 8),
              ...c.details.map(
                (d) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text('• $d'),
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        if (c.onEdit != null)
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              c.onEdit?.call();
            },
            child: const Text('Update'),
          ),
        if (c.onDelete != null)
          FilledButton.tonal(
            onPressed: () async {
              await c.onDelete?.call();
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Delete'),
          ),
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Close'),
        ),
      ],
    ),
  );
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.error});
  final String error;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(padding: const EdgeInsets.all(12), child: Text(error)),
  );
}

Future<void> _showAddRd(
  BuildContext context,
  WidgetRef ref, {
  RdMasterData? existing,
}) async {
  final owner = TextEditingController(text: existing?.ownerName ?? 'Owner');
  final bank = TextEditingController(text: existing?.bankName ?? '');
  final number = TextEditingController(text: existing?.rdNumber ?? '');
  final monthly = TextEditingController(
    text: existing != null ? existing.monthlyAmount.toString() : '',
  );
  final rate = TextEditingController(
    text: existing != null ? existing.interestRate.toString() : '7',
  );
  final start = TextEditingController(
    text:
        existing?.startDate ?? DateFormat('yyyy-MM-dd').format(DateTime.now()),
  );
  final maturity = TextEditingController(text: existing?.maturityDate ?? '');
  final months = TextEditingController(
    text: (existing?.totalMonths ?? 12).toString(),
  );
  final paid = TextEditingController(
    text: (existing?.paidMonths ?? 0).toString(),
  );

  await _showFormSheet(
    context,
    existing == null ? 'Add RD' : 'Edit RD',
    [owner, bank, number, monthly, rate, start, maturity, months, paid],
    [
      _field(owner, 'Owner'),
      _field(bank, 'Bank'),
      _field(number, 'RD Number'),
      _field(monthly, 'Monthly amount'),
      _field(rate, 'Rate %'),
      _dateField(context, start, 'Start date'),
      _dateField(context, maturity, 'Maturity date'),
      _field(months, 'Total months'),
      _field(paid, 'Paid months'),
    ],
    () async {
      final db = ref.read(appDatabaseProvider);
      if (existing == null) {
        await db.addRd(
          RdMasterCompanion.insert(
            ownerName: owner.text,
            bankName: bank.text,
            rdNumber: number.text,
            monthlyAmount: double.tryParse(monthly.text) ?? 0,
            interestRate: double.tryParse(rate.text) ?? 0,
            startDate: start.text,
            maturityDate: maturity.text,
            totalMonths: Value(int.tryParse(months.text) ?? 12),
            paidMonths: Value(int.tryParse(paid.text) ?? 0),
          ),
        );
      } else {
        await db.updateRdRecord(
          existing.copyWith(
            ownerName: owner.text,
            bankName: bank.text,
            rdNumber: number.text,
            monthlyAmount: double.tryParse(monthly.text) ?? 0,
            interestRate: double.tryParse(rate.text) ?? 0,
            startDate: start.text,
            maturityDate: maturity.text,
            totalMonths: int.tryParse(months.text) ?? 12,
            paidMonths: int.tryParse(paid.text) ?? 0,
          ),
        );
      }
    },
    validators: [
      () => _requiredText('Owner', owner),
      () => _requiredText('Bank', bank),
      () => _requiredText('RD Number', number),
      () => _requiredNumber('Monthly amount', monthly),
      () => _requiredNumber('Rate %', rate),
      () => _requiredText('Start date', start),
      () => _requiredText('Maturity date', maturity),
      () => _requiredNumber('Total months', months),
      () => _requiredNumber('Paid months', paid),
    ],
  );
}

Future<void> _showAddLoan(
  BuildContext context,
  WidgetRef ref, {
  LoanMasterData? existing,
}) async {
  final holder = TextEditingController(text: existing?.holderName ?? 'Owner');
  final bank = TextEditingController(text: existing?.bankName ?? '');
  final account = TextEditingController(text: existing?.accountNumber ?? '');
  final type = TextEditingController(text: existing?.loanType ?? 'Loan');
  final principal = TextEditingController(
    text: existing != null ? existing.principalAmount.toString() : '',
  );
  final outstanding = TextEditingController(
    text: existing != null ? existing.outstandingPrincipal.toString() : '',
  );
  final rate = TextEditingController(
    text: existing != null ? existing.interestRate.toString() : '',
  );
  final start = TextEditingController(
    text:
        existing?.startDate ?? DateFormat('yyyy-MM-dd').format(DateTime.now()),
  );
  final end = TextEditingController(text: existing?.endDate ?? '');

  await _showFormSheet(
    context,
    existing == null ? 'Add Loan' : 'Edit Loan',
    [holder, bank, account, type, principal, outstanding, rate, start, end],
    [
      _field(holder, 'Holder'),
      _field(bank, 'Lender'),
      _field(account, 'Account Number'),
      _field(type, 'Loan Type'),
      _field(principal, 'Principal amount'),
      _field(outstanding, 'Outstanding principal'),
      _field(rate, 'Interest %'),
      _dateField(context, start, 'Start date'),
      _dateField(context, end, 'End date'),
    ],
    () async {
      final db = ref.read(appDatabaseProvider);
      if (existing == null) {
        await db.addLoan(
          LoanMasterCompanion.insert(
            holderName: holder.text,
            bankName: bank.text,
            accountNumber: account.text,
            loanType: Value(type.text),
            principalAmount: double.tryParse(principal.text) ?? 0,
            outstandingPrincipal: double.tryParse(outstanding.text) ?? 0,
            interestRate: double.tryParse(rate.text) ?? 0,
            startDate: start.text,
            endDate: end.text,
          ),
        );
      } else {
        await db.updateLoanRecord(
          existing.copyWith(
            holderName: holder.text,
            bankName: bank.text,
            accountNumber: account.text,
            loanType: type.text,
            principalAmount: double.tryParse(principal.text) ?? 0,
            outstandingPrincipal: double.tryParse(outstanding.text) ?? 0,
            interestRate: double.tryParse(rate.text) ?? 0,
            startDate: start.text,
            endDate: end.text,
          ),
        );
      }
    },
    validators: [
      () => _requiredText('Holder', holder),
      () => _requiredText('Lender', bank),
      () => _requiredText('Account Number', account),
      () => _requiredText('Loan Type', type),
      () => _requiredNumber('Principal amount', principal),
      () => _requiredNumber('Outstanding principal', outstanding),
      () => _requiredNumber('Interest %', rate),
      () => _requiredText('Start date', start),
      () => _requiredText('End date', end),
    ],
  );
}

Future<void> _showAddBond(
  BuildContext context,
  WidgetRef ref, {
  BondMasterData? existing,
}) async {
  final owner = TextEditingController(text: existing?.ownerName ?? 'Owner');
  final issuer = TextEditingController(text: existing?.issuerName ?? '');
  final name = TextEditingController(text: existing?.instrumentName ?? '');
  final principal = TextEditingController(
    text: existing != null ? existing.principal.toString() : '',
  );
  final coupon = TextEditingController(
    text: existing != null ? existing.couponRate.toString() : '',
  );
  final payout = TextEditingController(
    text: existing?.payoutFrequency ?? 'monthly',
  );
  final start = TextEditingController(
    text:
        existing?.startDate ?? DateFormat('yyyy-MM-dd').format(DateTime.now()),
  );
  final maturity = TextEditingController(text: existing?.maturityDate ?? '');

  await _showFormSheet(
    context,
    existing == null ? 'Add Bond' : 'Edit Bond',
    [owner, issuer, name, principal, coupon, payout, start, maturity],
    [
      _field(owner, 'Owner'),
      _field(issuer, 'Issuer'),
      _field(name, 'Instrument name'),
      _field(principal, 'Principal'),
      _field(coupon, 'Coupon %'),
      _field(payout, 'Payout frequency'),
      _dateField(context, start, 'Start date'),
      _dateField(context, maturity, 'Maturity date'),
    ],
    () async {
      final db = ref.read(appDatabaseProvider);
      if (existing == null) {
        await db.addBond(
          BondMasterCompanion.insert(
            ownerName: owner.text,
            issuerName: issuer.text,
            instrumentName: name.text,
            principal: double.tryParse(principal.text) ?? 0,
            couponRate: double.tryParse(coupon.text) ?? 0,
            payoutFrequency: Value(payout.text),
            startDate: start.text,
            maturityDate: maturity.text,
          ),
        );
      } else {
        await db.updateBondRecord(
          existing.copyWith(
            ownerName: owner.text,
            issuerName: issuer.text,
            instrumentName: name.text,
            principal: double.tryParse(principal.text) ?? 0,
            couponRate: double.tryParse(coupon.text) ?? 0,
            payoutFrequency: payout.text,
            startDate: start.text,
            maturityDate: maturity.text,
          ),
        );
      }
    },
    validators: [
      () => _requiredText('Owner', owner),
      () => _requiredText('Issuer', issuer),
      () => _requiredText('Instrument name', name),
      () => _requiredNumber('Principal', principal),
      () => _requiredNumber('Coupon %', coupon),
      () => _requiredText('Payout frequency', payout),
      () => _requiredText('Start date', start),
      () => _requiredText('Maturity date', maturity),
    ],
  );
}

Future<void> _showAddEquity(
  BuildContext context,
  WidgetRef ref, {
  EquityHoldingData? existing,
}) async {
  final owner = TextEditingController(text: existing?.ownerName ?? 'Owner');
  final name = TextEditingController(text: existing?.instrumentName ?? '');
  final type = TextEditingController(text: existing?.instrumentType ?? 'stock');
  final qty = TextEditingController(
    text: existing != null ? existing.qty.toString() : '',
  );
  final invested = TextEditingController(
    text: existing != null ? existing.investedAmount.toString() : '',
  );
  final current = TextEditingController(
    text: existing != null ? existing.currentValue.toString() : '',
  );
  final asOf = TextEditingController(
    text: existing?.asOfDate ?? DateFormat('yyyy-MM-dd').format(DateTime.now()),
  );

  await _showFormSheet(
    context,
    existing == null ? 'Add Holding' : 'Edit Holding',
    [owner, name, type, qty, invested, current, asOf],
    [
      _field(owner, 'Owner'),
      _field(name, 'Instrument name'),
      _field(type, 'Type (stock/mutual_fund)'),
      _field(qty, 'Quantity'),
      _field(invested, 'Invested amount'),
      _field(current, 'Current value'),
      _dateField(context, asOf, 'As of date'),
    ],
    () async {
      final db = ref.read(appDatabaseProvider);
      if (existing == null) {
        await db.addEquity(
          EquityHoldingCompanion.insert(
            ownerName: owner.text,
            instrumentName: name.text,
            instrumentType: Value(type.text),
            qty: double.tryParse(qty.text) ?? 0,
            investedAmount: double.tryParse(invested.text) ?? 0,
            currentValue: double.tryParse(current.text) ?? 0,
            asOfDate: asOf.text,
          ),
        );
      } else {
        await db.updateEquityRecord(
          existing.copyWith(
            ownerName: owner.text,
            instrumentName: name.text,
            instrumentType: type.text,
            qty: double.tryParse(qty.text) ?? 0,
            investedAmount: double.tryParse(invested.text) ?? 0,
            currentValue: double.tryParse(current.text) ?? 0,
            asOfDate: asOf.text,
          ),
        );
      }
    },
    validators: [
      () => _requiredText('Owner', owner),
      () => _requiredText('Instrument name', name),
      () => _requiredText('Type', type),
      () => _requiredNumber('Quantity', qty),
      () => _requiredNumber('Invested amount', invested),
      () => _requiredNumber('Current value', current),
      () => _requiredText('As of date', asOf),
    ],
  );
}

Future<void> _showAddEpf(
  BuildContext context,
  WidgetRef ref, {
  EpfAccountData? existing,
}) async {
  final owner = TextEditingController(text: existing?.ownerName ?? 'Owner');
  final uan = TextEditingController(text: existing?.uan ?? '');
  final bal = TextEditingController(
    text: existing != null ? existing.balance.toString() : '',
  );
  final asOf = TextEditingController(
    text: existing?.asOfDate ?? DateFormat('yyyy-MM-dd').format(DateTime.now()),
  );

  await _showFormSheet(
    context,
    existing == null ? 'Add EPF Snapshot' : 'Edit EPF Snapshot',
    [owner, uan, bal, asOf],
    [
      _field(owner, 'Owner'),
      _field(uan, 'UAN'),
      _field(bal, 'Balance'),
      _dateField(context, asOf, 'As of date'),
    ],
    () async {
      final db = ref.read(appDatabaseProvider);
      if (existing == null) {
        await db.addEpf(
          EpfAccountCompanion.insert(
            ownerName: owner.text,
            uan: uan.text,
            balance: double.tryParse(bal.text) ?? 0,
            asOfDate: asOf.text,
          ),
        );
      } else {
        await db.updateEpfRecord(
          existing.copyWith(
            ownerName: owner.text,
            uan: uan.text,
            balance: double.tryParse(bal.text) ?? 0,
            asOfDate: asOf.text,
          ),
        );
      }
    },
    validators: [
      () => _requiredText('Owner', owner),
      () => _requiredText('UAN', uan),
      () => _requiredNumber('Balance', bal),
      () => _requiredText('As of date', asOf),
    ],
  );
}

Future<void> _showAddPpf(
  BuildContext context,
  WidgetRef ref, {
  PpfAccountData? existing,
}) async {
  final owner = TextEditingController(text: existing?.ownerName ?? 'Owner');
  final acc = TextEditingController(text: existing?.accountNumber ?? '');
  final bal = TextEditingController(
    text: existing != null ? existing.balance.toString() : '',
  );
  final asOf = TextEditingController(
    text: existing?.asOfDate ?? DateFormat('yyyy-MM-dd').format(DateTime.now()),
  );
  final maturity = TextEditingController(text: existing?.maturityDate ?? '');

  await _showFormSheet(
    context,
    existing == null ? 'Add PPF Snapshot' : 'Edit PPF Snapshot',
    [owner, acc, bal, asOf, maturity],
    [
      _field(owner, 'Owner'),
      _field(acc, 'Account number'),
      _field(bal, 'Balance'),
      _dateField(context, asOf, 'As of date'),
      _dateField(context, maturity, 'Maturity date'),
    ],
    () async {
      final db = ref.read(appDatabaseProvider);
      if (existing == null) {
        await db.addPpf(
          PpfAccountCompanion.insert(
            ownerName: owner.text,
            accountNumber: acc.text,
            balance: double.tryParse(bal.text) ?? 0,
            asOfDate: asOf.text,
            maturityDate: maturity.text,
          ),
        );
      } else {
        await db.updatePpfRecord(
          existing.copyWith(
            ownerName: owner.text,
            accountNumber: acc.text,
            balance: double.tryParse(bal.text) ?? 0,
            asOfDate: asOf.text,
            maturityDate: maturity.text,
          ),
        );
      }
    },
    validators: [
      () => _requiredText('Owner', owner),
      () => _requiredText('Account number', acc),
      () => _requiredNumber('Balance', bal),
      () => _requiredText('As of date', asOf),
      () => _requiredText('Maturity date', maturity),
    ],
  );
}

Future<void> _showAddInsurance(
  BuildContext context,
  WidgetRef ref, {
  InsuranceTrackerData? existing,
}) async {
  final owner = TextEditingController(text: existing?.ownerName ?? 'Owner');
  final insurer = TextEditingController(text: existing?.insurer ?? '');
  final type = TextEditingController(text: existing?.policyType ?? 'Term');
  final policy = TextEditingController(text: existing?.policyNumber ?? '');
  final premium = TextEditingController(
    text: existing != null ? existing.premiumAmount.toString() : '',
  );
  final coverage = TextEditingController(
    text: existing != null ? existing.coverageAmount.toString() : '',
  );
  final due = TextEditingController(text: existing?.dueDate ?? '');

  await _showFormSheet(
    context,
    existing == null ? 'Add Insurance' : 'Edit Insurance',
    [owner, insurer, type, policy, premium, coverage, due],
    [
      _field(owner, 'Owner'),
      _field(insurer, 'Insurer'),
      _field(type, 'Policy type'),
      _field(policy, 'Policy number'),
      _field(premium, 'Premium amount'),
      _field(coverage, 'Coverage amount'),
      _dateField(context, due, 'Due date'),
    ],
    () async {
      final db = ref.read(appDatabaseProvider);
      if (existing == null) {
        await db.addInsurance(
          InsuranceTrackerCompanion.insert(
            ownerName: owner.text,
            insurer: insurer.text,
            policyType: type.text,
            policyNumber: policy.text,
            premiumAmount: double.tryParse(premium.text) ?? 0,
            coverageAmount: Value(double.tryParse(coverage.text) ?? 0),
            dueDate: due.text,
          ),
        );
      } else {
        await db.updateInsuranceRecord(
          existing.copyWith(
            ownerName: owner.text,
            insurer: insurer.text,
            policyType: type.text,
            policyNumber: policy.text,
            premiumAmount: double.tryParse(premium.text) ?? 0,
            coverageAmount: double.tryParse(coverage.text) ?? 0,
            dueDate: due.text,
          ),
        );
      }
    },
    validators: [
      () => _requiredText('Owner', owner),
      () => _requiredText('Insurer', insurer),
      () => _requiredText('Policy type', type),
      () => _requiredText('Policy number', policy),
      () => _requiredNumber('Premium amount', premium),
      () => _requiredNumber('Coverage amount', coverage),
      () => _requiredText('Due date', due),
    ],
  );
}

Future<void> _showAddPhysicalAsset(
  BuildContext context,
  WidgetRef ref, {
  PhysicalAsset? existing,
}) async {
  final owner = TextEditingController(text: existing?.ownerName ?? 'Owner');
  final type = TextEditingController(text: existing?.assetType ?? 'Gold');
  final qty = TextEditingController(
    text: existing != null ? existing.quantity.toString() : '1',
  );
  final buyRate = TextEditingController(
    text: existing != null ? existing.purchaseRate.toString() : '',
  );
  final current = TextEditingController(
    text: existing != null ? existing.currentValue.toString() : '',
  );
  final date = TextEditingController(
    text:
        existing?.purchaseDate ??
        DateFormat('yyyy-MM-dd').format(DateTime.now()),
  );

  await _showFormSheet(
    context,
    existing == null ? 'Add Physical Asset' : 'Edit Physical Asset',
    [owner, type, qty, buyRate, current, date],
    [
      _field(owner, 'Owner'),
      _field(type, 'Asset type'),
      _field(qty, 'Quantity'),
      _field(buyRate, 'Purchase rate'),
      _field(current, 'Current value'),
      _dateField(context, date, 'Purchase date'),
    ],
    () async {
      final db = ref.read(appDatabaseProvider);
      if (existing == null) {
        await db.addPhysicalAsset(
          PhysicalAssetsCompanion.insert(
            ownerName: owner.text,
            assetType: type.text,
            quantity: Value(double.tryParse(qty.text) ?? 1),
            purchaseRate: double.tryParse(buyRate.text) ?? 0,
            currentValue: double.tryParse(current.text) ?? 0,
            purchaseDate: date.text,
          ),
        );
      } else {
        await db.updatePhysicalAssetRecord(
          existing.copyWith(
            ownerName: owner.text,
            assetType: type.text,
            quantity: double.tryParse(qty.text) ?? 1,
            purchaseRate: double.tryParse(buyRate.text) ?? 0,
            currentValue: double.tryParse(current.text) ?? 0,
            purchaseDate: date.text,
          ),
        );
      }
    },
    validators: [
      () => _requiredText('Owner', owner),
      () => _requiredText('Asset type', type),
      () => _requiredNumber('Quantity', qty),
      () => _requiredNumber('Purchase rate', buyRate),
      () => _requiredNumber('Current value', current),
      () => _requiredText('Purchase date', date),
    ],
  );
}

Future<void> _showAddIncentive(
  BuildContext context,
  WidgetRef ref, {
  IncentiveTrackerData? existing,
}) async {
  final bank = TextEditingController(text: existing?.bankName ?? '');
  final exp = TextEditingController(
    text: existing != null ? existing.expectedAmount.toString() : '',
  );
  final rec = TextEditingController(
    text: existing != null ? existing.receivedAmount.toString() : '0',
  );
  final date = TextEditingController(text: existing?.expectedDate ?? '');
  final expectedValue = double.tryParse(exp.text) ?? 0;
  final receivedValue = double.tryParse(rec.text) ?? 0;
  final autoStatus = receivedValue <= 0
      ? 'pending'
      : (receivedValue < expectedValue ? 'partial' : 'received');

  await _showFormSheet(
    context,
    existing == null ? 'Add Incentive' : 'Edit Incentive',
    [bank, exp, rec, date],
    [
      _field(bank, 'Bank/Issuer'),
      _field(exp, 'Expected amount'),
      _field(rec, 'Received amount'),
      _dateField(context, date, 'Expected date'),
      _field(
        TextEditingController(text: autoStatus),
        'Status (auto)',
        readOnly: true,
      ),
    ],
    () async {
      final db = ref.read(appDatabaseProvider);
      final expected = double.tryParse(exp.text) ?? 0;
      final received = double.tryParse(rec.text) ?? 0;
      final status = received <= 0
          ? 'pending'
          : (received < expected ? 'partial' : 'received');
      final receivedDate = received > 0
          ? (existing?.receivedDate ?? DateFormat('yyyy-MM-dd').format(DateTime.now()))
          : null;
      if (existing == null) {
        await db.addIncentive(
          IncentiveTrackerCompanion.insert(
            bankName: bank.text,
            expectedAmount: expected,
            receivedAmount: Value(received),
            expectedDate: date.text,
            receivedDate: Value(receivedDate),
            status: Value(status),
          ),
        );
      } else {
        await db.updateIncentiveRecord(
          existing.copyWith(
            bankName: bank.text,
            expectedAmount: expected,
            receivedAmount: received,
            expectedDate: date.text,
            receivedDate: Value(receivedDate),
            status: status,
          ),
        );
        if (existing.relatedType.toUpperCase() == 'FD' &&
            existing.relatedId != null) {
          final fd = await (db.select(db.fdMaster)
                ..where((t) => t.id.equals(existing.relatedId!)))
              .getSingleOrNull();
          if (fd != null) {
            await db.updateFdRecord(fd.copyWith(incentiveReceived: received));
          }
        }
      }
    },
    validators: [
      () => _requiredText('Bank/Issuer', bank),
      () => _requiredNumber('Expected amount', exp),
      () => _requiredNumber('Received amount', rec),
      () => _requiredText('Expected date', date),
    ],
  );
}

Future<void> _showAddFamily(
  BuildContext context,
  WidgetRef ref, {
  FamilyMember? existing,
}) async {
  final name = TextEditingController(text: existing?.name ?? '');
  final relation = TextEditingController(text: existing?.relation ?? '');

  await _showFormSheet(
    context,
    existing == null ? 'Add Family Member' : 'Edit Family Member',
    [name, relation],
    [_field(name, 'Name'), _field(relation, 'Relation')],
    () async {
      final db = ref.read(appDatabaseProvider);
      if (existing == null) {
        await db.addFamily(
          FamilyMembersCompanion.insert(
            name: name.text,
            relation: Value(relation.text),
          ),
        );
      } else {
        await db.updateFamilyRecord(
          existing.copyWith(name: name.text, relation: Value(relation.text)),
        );
      }
    },
    validators: [
      () => _requiredText('Name', name),
      () => _requiredText('Relation', relation),
    ],
  );
}

Future<void> _pickDateInto(
  BuildContext context,
  TextEditingController controller,
) async {
  final now = DateTime.now();
  final parsed = DateTime.tryParse(controller.text.trim());
  final picked = await showDatePicker(
    context: context,
    firstDate: DateTime(now.year - 20),
    lastDate: DateTime(now.year + 30),
    initialDate: parsed ?? now,
  );
  if (picked != null) {
    controller.text = DateFormat('yyyy-MM-dd').format(picked);
  }
}

Widget _dateField(
  BuildContext context,
  TextEditingController c,
  String label,
) => Padding(
  padding: const EdgeInsets.only(bottom: 10),
  child: TextField(
    controller: c,
    readOnly: true,
    onTap: () => _pickDateInto(context, c),
    decoration: InputDecoration(
      labelText: label,
      suffixIcon: const Icon(Icons.calendar_today_outlined),
    ),
  ),
);

Widget _field(
  TextEditingController c,
  String label, {
  bool readOnly = false,
}) => Padding(
  padding: const EdgeInsets.only(bottom: 10),
  child: TextField(
    controller: c,
    readOnly: readOnly,
    decoration: InputDecoration(labelText: label),
  ),
);

String? _requiredText(String label, TextEditingController c) {
  if (c.text.trim().isEmpty) return '$label is required';
  return null;
}

String? _requiredNumber(String label, TextEditingController c) {
  if (c.text.trim().isEmpty) return '$label is required';
  if (double.tryParse(c.text.trim()) == null) return '$label must be a number';
  return null;
}

Future<void> _showFormSheet(
  BuildContext context,
  String title,
  List<TextEditingController> ctrls,
  List<Widget> fields,
  Future<void> Function() onSave,
  {
  List<String? Function()> validators = const [],
}
) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    elevation: 0,
    builder: (ctx) {
      final inset = MediaQuery.of(ctx).viewInsets.bottom;
      final theme = Theme.of(ctx);
      return AnimatedPadding(
        duration: const Duration(milliseconds: 170),
        curve: Curves.easeOut,
        padding: EdgeInsets.fromLTRB(12, 12, 12, inset + 12),
        child: Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    child: Container(
                      width: 36,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.outlineVariant,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  Text(
                    title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...fields,
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () async {
                        for (final v in validators) {
                          final error = v();
                          if (error != null) {
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(SnackBar(content: Text(error)));
                            return;
                          }
                        }
                        await onSave();
                        if (!ctx.mounted) return;
                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(const SnackBar(content: Text('Saved')));
                      },
                      child: const Text('Save'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
  for (final c in ctrls) {
    c.dispose();
  }
}
