// Lab 01b: Hello Flutter, Tip Calculator.
//
// Note: the lab starter imports package:flutter/material.dart. Since
// Flutter 3.47 that import is deprecated in favor of
// package:material_ui/material_ui.dart, so this file uses the new one to keep
// flutter analyze clean.
import 'package:material_ui/material_ui.dart';

void main() => runApp(const TipApp());

class TipApp extends StatelessWidget {
  const TipApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tip Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const TipPage(),
    );
  }
}

/// Reads the bill the user typed.
///
/// Returns null when the text is empty, is not a number, is negative, or is
/// not a finite number (for example "NaN" or "Infinity").
double? parseBill(String input) {
  final value = double.tryParse(input.trim());
  if (value == null || !value.isFinite || value < 0) {
    return null;
  }
  return value;
}

({double tip, double total}) computeTip(double bill, int percent) {
  final tip = bill * percent / 100;
  return (tip: tip, total: bill + tip);
}

class TipPage extends StatefulWidget {
  const TipPage({super.key});

  @override
  State<TipPage> createState() => _TipPageState();
}

class _TipPageState extends State<TipPage> {
  final _billController = TextEditingController();
  int _percent = 15;

  @override
  void dispose() {
    _billController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bill = parseBill(_billController.text);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tip Calculator'),
        backgroundColor: colorScheme.primaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _billController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Bill amount',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 10, label: Text('10%')),
                ButtonSegment(value: 15, label: Text('15%')),
                ButtonSegment(value: 20, label: Text('20%')),
              ],
              selected: {_percent},
              onSelectionChanged: (selection) {
                setState(() => _percent = selection.first);
              },
            ),
            const SizedBox(height: 24),
            if (bill == null)
              Text(
                'Enter a valid amount',
                style: TextStyle(color: colorScheme.error, fontSize: 18),
              )
            else
              _Totals(result: computeTip(bill, _percent)),
          ],
        ),
      ),
    );
  }
}

class _Totals extends StatelessWidget {
  const _Totals({required this.result});

  final ({double tip, double total}) result;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _AmountRow(label: 'Tip', amount: result.tip),
        const SizedBox(height: 8),
        _AmountRow(label: 'Total', amount: result.total, isBold: true),
      ],
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({
    required this.label,
    required this.amount,
    this.isBold = false,
  });

  final String label;
  final double amount;
  final bool isBold;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: 20,
      fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(amount.toStringAsFixed(2), style: style),
      ],
    );
  }
}
