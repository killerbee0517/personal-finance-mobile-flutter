import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class FdCalculatorPage extends StatefulWidget {
  const FdCalculatorPage({super.key});

  @override
  State<FdCalculatorPage> createState() => _FdCalculatorPageState();
}

class _FdCalculatorPageState extends State<FdCalculatorPage> {
  final _currency = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '\u20B9',
    decimalDigits: 0,
  );
  final _principal = TextEditingController(text: '100000');
  final _rate = TextEditingController(text: '7.5');
  final _years = TextEditingController(text: '5');

  @override
  void dispose() {
    _principal.dispose();
    _rate.dispose();
    _years.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = double.tryParse(_principal.text) ?? 0;
    final r = (double.tryParse(_rate.text) ?? 0) / 100;
    final y = double.tryParse(_years.text) ?? 0;
    final maturity = p * pow(1 + r, y);

    return _CalculatorScaffold(
      title: 'FD Calculator',
      fields: [
        _FieldInput(
          label: 'Total investment',
          controller: _principal,
          onChanged: (_) => setState(() {}),
        ),
        _FieldInput(
          label: 'Rate of interest (p.a %)',
          controller: _rate,
          onChanged: (_) => setState(() {}),
        ),
        _FieldInput(
          label: 'Time period (years)',
          controller: _years,
          onChanged: (_) => setState(() {}),
        ),
      ],
      results: [
        _ResultRow('Invested amount', _currency.format(p)),
        _ResultRow('Est. returns', _currency.format(max(maturity - p, 0))),
        _ResultRow('Total value', _currency.format(maturity)),
      ],
    );
  }
}

class RdCalculatorPage extends StatefulWidget {
  const RdCalculatorPage({super.key});

  @override
  State<RdCalculatorPage> createState() => _RdCalculatorPageState();
}

class _RdCalculatorPageState extends State<RdCalculatorPage> {
  final _currency = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '\u20B9',
    decimalDigits: 0,
  );
  final _monthly = TextEditingController(text: '10000');
  final _rate = TextEditingController(text: '7');
  final _months = TextEditingController(text: '36');

  @override
  void dispose() {
    _monthly.dispose();
    _rate.dispose();
    _months.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final monthly = double.tryParse(_monthly.text) ?? 0;
    final annual = (double.tryParse(_rate.text) ?? 0) / 100;
    final months = int.tryParse(_months.text) ?? 0;
    final maturity = _rdMaturity(monthly, annual, months);
    final invested = monthly * months;

    return _CalculatorScaffold(
      title: 'RD Calculator',
      fields: [
        _FieldInput(
          label: 'Monthly investment',
          controller: _monthly,
          onChanged: (_) => setState(() {}),
        ),
        _FieldInput(
          label: 'Rate of interest (p.a %)',
          controller: _rate,
          onChanged: (_) => setState(() {}),
        ),
        _FieldInput(
          label: 'Time period (months)',
          controller: _months,
          onChanged: (_) => setState(() {}),
        ),
      ],
      results: [
        _ResultRow('Invested amount', _currency.format(invested)),
        _ResultRow(
          'Est. returns',
          _currency.format(max(maturity - invested, 0)),
        ),
        _ResultRow('Total value', _currency.format(maturity)),
      ],
    );
  }

  double _rdMaturity(double monthly, double annualRate, int months) {
    if (monthly <= 0 || months <= 0) return 0;
    final r = annualRate / 12;
    if (r == 0) return monthly * months;
    return monthly * ((pow(1 + r, months) - 1) / r) * (1 + r);
  }
}

class SipCalculatorPage extends StatefulWidget {
  const SipCalculatorPage({super.key});

  @override
  State<SipCalculatorPage> createState() => _SipCalculatorPageState();
}

class _SipCalculatorPageState extends State<SipCalculatorPage> {
  final _currency = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '\u20B9',
    decimalDigits: 0,
  );
  final _monthly = TextEditingController(text: '10000');
  final _rate = TextEditingController(text: '12');
  final _years = TextEditingController(text: '10');

  @override
  void dispose() {
    _monthly.dispose();
    _rate.dispose();
    _years.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final monthly = double.tryParse(_monthly.text) ?? 0;
    final annual = (double.tryParse(_rate.text) ?? 0) / 100;
    final years = double.tryParse(_years.text) ?? 0;
    final months = (years * 12).round();
    final invested = monthly * months;
    final maturity = _sipMaturity(monthly, annual, months);

    return _CalculatorScaffold(
      title: 'SIP Calculator',
      fields: [
        _FieldInput(
          label: 'Monthly investment',
          controller: _monthly,
          onChanged: (_) => setState(() {}),
        ),
        _FieldInput(
          label: 'Expected return rate (p.a %)',
          controller: _rate,
          onChanged: (_) => setState(() {}),
        ),
        _FieldInput(
          label: 'Time period (years)',
          controller: _years,
          onChanged: (_) => setState(() {}),
        ),
      ],
      results: [
        _ResultRow('Invested amount', _currency.format(invested)),
        _ResultRow(
          'Est. returns',
          _currency.format(max(maturity - invested, 0)),
        ),
        _ResultRow('Total value', _currency.format(maturity)),
      ],
    );
  }

  double _sipMaturity(double monthly, double annualRate, int months) {
    if (monthly <= 0 || months <= 0) return 0;
    final r = annualRate / 12;
    if (r == 0) return monthly * months;
    return monthly * ((pow(1 + r, months) - 1) / r) * (1 + r);
  }
}

class SwpCalculatorPage extends StatefulWidget {
  const SwpCalculatorPage({super.key});

  @override
  State<SwpCalculatorPage> createState() => _SwpCalculatorPageState();
}

class _SwpCalculatorPageState extends State<SwpCalculatorPage> {
  final _currency = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '\u20B9',
    decimalDigits: 0,
  );
  final _investment = TextEditingController(text: '500000');
  final _withdrawal = TextEditingController(text: '10000');
  final _rate = TextEditingController(text: '8');
  final _years = TextEditingController(text: '5');

  @override
  void dispose() {
    _investment.dispose();
    _withdrawal.dispose();
    _rate.dispose();
    _years.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final invest = double.tryParse(_investment.text) ?? 0;
    final withdraw = double.tryParse(_withdrawal.text) ?? 0;
    final annual = (double.tryParse(_rate.text) ?? 0) / 100;
    final years = double.tryParse(_years.text) ?? 0;
    final months = (years * 12).round();

    double corpus = invest;
    for (var i = 0; i < months; i++) {
      corpus = (corpus * (1 + annual / 12)) - withdraw;
      if (corpus < 0) {
        corpus = 0;
        break;
      }
    }

    return _CalculatorScaffold(
      title: 'SWP Calculator',
      fields: [
        _FieldInput(
          label: 'Total investment',
          controller: _investment,
          onChanged: (_) => setState(() {}),
        ),
        _FieldInput(
          label: 'Withdrawal per month',
          controller: _withdrawal,
          onChanged: (_) => setState(() {}),
        ),
        _FieldInput(
          label: 'Expected return rate (p.a %)',
          controller: _rate,
          onChanged: (_) => setState(() {}),
        ),
        _FieldInput(
          label: 'Time period (years)',
          controller: _years,
          onChanged: (_) => setState(() {}),
        ),
      ],
      results: [
        _ResultRow('Total investment', _currency.format(invest)),
        _ResultRow('Total withdrawal', _currency.format(withdraw * months)),
        _ResultRow('Final value', _currency.format(corpus)),
      ],
    );
  }
}

class _CalculatorScaffold extends StatelessWidget {
  const _CalculatorScaffold({
    required this.title,
    required this.fields,
    required this.results,
  });

  final String title;
  final List<Widget> fields;
  final List<Widget> results;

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
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Inputs',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                ...fields,
                const SizedBox(height: 6),
                const Divider(),
                const SizedBox(height: 8),
                Text(
                  'Results',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                ...results,
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _FieldInput extends StatelessWidget {
  const _FieldInput({
    required this.label,
    required this.controller,
    required this.onChanged,
  });

  final String label;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        onChanged: onChanged,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Color(0xFF64748B)),
            ),
          ),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
