import 'package:flutter/material.dart';
import '../theme/app_tokens.dart';
import 'add_money_success_screen.dart';

class AddMoneyScreen extends StatefulWidget {
  const AddMoneyScreen({super.key});
  @override State<AddMoneyScreen> createState() => _AddMoneyScreenState();
}

class _AddMoneyScreenState extends State<AddMoneyScreen> {
  final _amount = TextEditingController();
  String _card = 'Visa •• 4242';

  double get _usd => double.tryParse(_amount.text) ?? 0;

  @override Widget build(BuildContext context) {
    final valid = _usd >= 1;
    return Scaffold(
      appBar: AppBar(title: const Text('Add money'), leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context))),
      body: Padding(
        padding: const EdgeInsets.all(AppTokens.s20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Step 1 — Amount & card', style: TextStyle(color: AppTokens.textSecondary, fontSize: AppTokens.caption)),
          const SizedBox(height: AppTokens.s24),
          const Text('Amount to add (USD)', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: AppTokens.s8),
          TextField(controller: _amount, keyboardType: const TextInputType.numberWithOptions(decimal: true), onChanged: (_) => setState(() {}), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold), decoration: InputDecoration(prefixText: '\$ ', hintText: '0.00', filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppTokens.radiusInput)))),
          const SizedBox(height: AppTokens.s24),
          const Text('Pay from', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: AppTokens.s8),
          ...['Visa •• 4242', 'Mastercard •• 5555'].map((c) => Card(
            color: _card == c ? AppTokens.primary.withOpacity(0.08) : Colors.white,
            child: RadioListTile<String>(value: c, groupValue: _card, onChanged: (v) => setState(() => _card = v!), title: Text(c), activeColor: AppTokens.primary),
          )),
          if (valid) ...[
            const SizedBox(height: AppTokens.s16),
            Container(padding: const EdgeInsets.all(AppTokens.s16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(AppTokens.radiusCard), border: Border.all(color: AppTokens.border)), child: Column(children: [
              _row('You add', '\$${_usd.toStringAsFixed(2)}'),
              _row('Fee', 'Free'),
              const Divider(),
              _row('Total charged to card', '\$${_usd.toStringAsFixed(2)}', bold: true),
            ])),
          ],
          const Spacer(),
          ElevatedButton(onPressed: valid ? () async {
            final added = await Navigator.push<double>(context, MaterialPageRoute(builder: (_) => AddMoneySuccessScreen(amount: _usd, card: _card)));
            if (added != null && context.mounted) Navigator.pop(context, added);
          } : null, child: const Text('Add money')),
        ]),
      ),
    );
  }

  Widget _row(String l, String v, {bool bold = false}) => Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(l, style: const TextStyle(color: AppTokens.textSecondary)), Text(v, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal))]));
}