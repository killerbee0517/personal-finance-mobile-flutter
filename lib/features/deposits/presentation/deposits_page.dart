import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';

class DepositsPage extends ConsumerWidget {
  const DepositsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fds = ref.watch(fdListProvider);
    final theme = Theme.of(context);
    final currency = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '\u20B9',
      decimalDigits: 0,
    );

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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Deposits',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              FilledButton.icon(
                onPressed: () async {
                  await showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (_) => const _AddFdSheet(),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text('Add FD'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        fds.when(
          data: (items) {
            if (items.isEmpty) {
              return const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No deposits yet. Tap "Add FD" to create one.'),
                ),
              );
            }
            return Column(
              children: items.map((fd) {
                final chips = <Widget>[
                  if (fd.isLoanBacked)
                    const Padding(
                      padding: EdgeInsets.only(right: 4),
                      child: Chip(
                        label: Text(
                          'Loan-backed',
                          style: TextStyle(fontSize: 11),
                        ),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  if (fd.isReserved)
                    const Chip(
                      label: Text('Reserved', style: TextStyle(fontSize: 11)),
                      visualDensity: VisualDensity.compact,
                    ),
                ];

                final pendingIncentive =
                    (fd.principal * fd.incentivePercentage / 100) -
                    fd.incentiveReceived;

                return Dismissible(
                  key: ValueKey(fd.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    color: Colors.red,
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) async {
                    final db = ref.read(appDatabaseProvider);
                    await db.deleteFd(fd.id);
                    await db.syncIncentivesFromDeposits();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Deleted ${fd.fdNumber}')),
                    );
                  },
                  child: Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      onTap: () =>
                          _showDepositActions(context, ref, fd, currency),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      title: Text('${fd.bankName} | ${fd.fdNumber}'),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Owner: ${fd.ownerName} | Rate: ${fd.interestRate.toStringAsFixed(2)}%',
                          ),
                          Text('Maturity: ${fd.maturityDate}'),
                          Text(
                            'Pending incentive: ${currency.format(pendingIncentive)}',
                          ),
                          if (chips.isNotEmpty) Wrap(children: chips),
                        ],
                      ),
                      trailing: Text(
                        currency.format(fd.principal),
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      isThreeLine: chips.isNotEmpty,
                    ),
                  ),
                );
              }).toList(),
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.only(top: 24),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Could not load deposits: $e'),
            ),
          ),
        ),
      ],
    );
  }
}

Future<void> _showDepositActions(
  BuildContext context,
  WidgetRef ref,
  FdMasterData fd,
  NumberFormat currency,
) async {
  final pendingIncentive =
      (fd.principal * fd.incentivePercentage / 100) - fd.incentiveReceived;
  await showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text('${fd.bankName} | ${fd.fdNumber}'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Owner: ${fd.ownerName}'),
            Text('Principal: ${currency.format(fd.principal)}'),
            Text('Rate: ${fd.interestRate.toStringAsFixed(2)}%'),
            Text('Deposit: ${fd.depositDate}'),
            Text('Maturity: ${fd.maturityDate}'),
            Text('Funding: ${fd.fundingType}'),
            Text('Incentive %: ${fd.incentivePercentage.toStringAsFixed(2)}%'),
            Text('Incentive received: ${currency.format(fd.incentiveReceived)}'),
            Text('Incentive pending: ${currency.format(pendingIncentive)}'),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () async {
            Navigator.pop(ctx);
            await showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => _AddFdSheet(existing: fd),
            );
          },
          child: const Text('Update'),
        ),
        FilledButton.tonal(
          onPressed: () async {
            final db = ref.read(appDatabaseProvider);
            await db.deleteFd(fd.id);
            await db.syncIncentivesFromDeposits();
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

class _AddFdSheet extends ConsumerStatefulWidget {
  const _AddFdSheet({this.existing});

  final FdMasterData? existing;

  @override
  ConsumerState<_AddFdSheet> createState() => _AddFdSheetState();
}

class _AddFdSheetState extends ConsumerState<_AddFdSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _ownerCtrl;
  late final TextEditingController _bankCtrl;
  late final TextEditingController _fdNumberCtrl;
  late final TextEditingController _principalCtrl;
  late final TextEditingController _rateCtrl;
  late final TextEditingController _incentivePctCtrl;
  late final TextEditingController _incentiveReceivedCtrl;
  late final TextEditingController _depositDateCtrl;
  late final TextEditingController _maturityDateCtrl;
  late bool _isLoanBacked;
  late bool _isReserved;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _ownerCtrl = TextEditingController(text: existing?.ownerName ?? 'Owner');
    _bankCtrl = TextEditingController(text: existing?.bankName ?? '');
    _fdNumberCtrl = TextEditingController(text: existing?.fdNumber ?? '');
    _principalCtrl = TextEditingController(
      text: existing != null ? existing.principal.toString() : '',
    );
    _rateCtrl = TextEditingController(
      text: existing != null ? existing.interestRate.toString() : '',
    );
    _incentivePctCtrl = TextEditingController(
      text: existing != null ? existing.incentivePercentage.toString() : '0',
    );
    _incentiveReceivedCtrl = TextEditingController(
      text: existing != null ? existing.incentiveReceived.toString() : '0',
    );
    _depositDateCtrl = TextEditingController(text: existing?.depositDate ?? '');
    _maturityDateCtrl = TextEditingController(text: existing?.maturityDate ?? '');
    _isLoanBacked = existing?.isLoanBacked ?? false;
    _isReserved = existing?.isReserved ?? false;
  }

  @override
  void dispose() {
    _ownerCtrl.dispose();
    _bankCtrl.dispose();
    _fdNumberCtrl.dispose();
    _principalCtrl.dispose();
    _rateCtrl.dispose();
    _incentivePctCtrl.dispose();
    _incentiveReceivedCtrl.dispose();
    _depositDateCtrl.dispose();
    _maturityDateCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate(TextEditingController target) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year - 10),
      lastDate: DateTime(now.year + 20),
      initialDate: now,
    );
    if (picked != null) {
      target.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }

  double _num(TextEditingController controller) {
    return double.tryParse(controller.text.trim()) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets;
    final currency = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '\u20B9',
      decimalDigits: 0,
    );
    final expectedIncentive = _num(_principalCtrl) * _num(_incentivePctCtrl) / 100;
    final pendingIncentive = expectedIncentive - _num(_incentiveReceivedCtrl);

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: viewInsets.bottom + 16,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.existing == null ? 'Add Deposit' : 'Edit Deposit',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ownerCtrl,
                decoration: const InputDecoration(labelText: 'Owner'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Owner is required'
                    : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _bankCtrl,
                decoration: const InputDecoration(labelText: 'Bank / Issuer'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Bank is required' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _fdNumberCtrl,
                decoration: const InputDecoration(labelText: 'Deposit number'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Deposit number is required'
                    : null,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _principalCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(labelText: 'Principal'),
                      onChanged: (_) => setState(() {}),
                      validator: (v) => (double.tryParse(v ?? '') == null)
                          ? 'Enter valid principal'
                          : null,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      controller: _rateCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(labelText: 'Rate (%)'),
                      validator: (v) => (double.tryParse(v ?? '') == null)
                          ? 'Enter valid rate'
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _incentivePctCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(labelText: 'Incentive (%)'),
                      onChanged: (_) => setState(() {}),
                      validator: (v) => (double.tryParse(v ?? '') == null)
                          ? 'Enter valid incentive %'
                          : null,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      controller: _incentiveReceivedCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Incentive received',
                      ),
                      onChanged: (_) => setState(() {}),
                      validator: (v) => (double.tryParse(v ?? '') == null)
                          ? 'Enter valid amount'
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Expected incentive: ${currency.format(expectedIncentive)}    Pending: ${currency.format(pendingIncentive)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      readOnly: true,
                      controller: _depositDateCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Deposit date',
                        suffixIcon: Icon(Icons.calendar_today_outlined),
                      ),
                      onTap: () => _pickDate(_depositDateCtrl),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Deposit date is required'
                          : null,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      readOnly: true,
                      controller: _maturityDateCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Maturity date',
                        suffixIcon: Icon(Icons.calendar_today_outlined),
                      ),
                      onTap: () => _pickDate(_maturityDateCtrl),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Maturity date is required'
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Loan-backed'),
                value: _isLoanBacked,
                onChanged: (value) => setState(() => _isLoanBacked = value),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Reserved deposit'),
                value: _isReserved,
                onChanged: (value) => setState(() => _isReserved = value),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) return;
                    final db = ref.read(appDatabaseProvider);
                    final existing = widget.existing;
                    if (existing == null) {
                      await db.addFd(
                        FdMasterCompanion.insert(
                          instrumentType: const Value('FD'),
                          ownerName: _ownerCtrl.text.trim(),
                          bankName: _bankCtrl.text.trim(),
                          fdNumber: _fdNumberCtrl.text.trim(),
                          principal: double.parse(_principalCtrl.text.trim()),
                          interestRate: double.parse(_rateCtrl.text.trim()),
                          incentivePercentage: Value(
                            double.parse(_incentivePctCtrl.text.trim()),
                          ),
                          incentiveReceived: Value(
                            double.parse(_incentiveReceivedCtrl.text.trim()),
                          ),
                          depositDate: _depositDateCtrl.text.trim(),
                          maturityDate: _maturityDateCtrl.text.trim(),
                          isLoanBacked: Value(_isLoanBacked),
                          isReserved: Value(_isReserved),
                          fundingType: const Value('self'),
                        ),
                      );
                    } else {
                      await db.updateFdRecord(
                        existing.copyWith(
                          ownerName: _ownerCtrl.text.trim(),
                          bankName: _bankCtrl.text.trim(),
                          fdNumber: _fdNumberCtrl.text.trim(),
                          principal: double.parse(_principalCtrl.text.trim()),
                          interestRate: double.parse(_rateCtrl.text.trim()),
                          incentivePercentage: double.parse(
                            _incentivePctCtrl.text.trim(),
                          ),
                          incentiveReceived: double.parse(
                            _incentiveReceivedCtrl.text.trim(),
                          ),
                          depositDate: _depositDateCtrl.text.trim(),
                          maturityDate: _maturityDateCtrl.text.trim(),
                          isLoanBacked: _isLoanBacked,
                          isReserved: _isReserved,
                        ),
                      );
                    }
                    await db.syncIncentivesFromDeposits();
                    if (!context.mounted) return;
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          existing == null
                              ? 'Deposit added'
                              : 'Deposit updated',
                        ),
                      ),
                    );
                  },
                  child: Text(
                    widget.existing == null ? 'Save Deposit' : 'Update Deposit',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
