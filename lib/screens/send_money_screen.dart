import 'package:flutter/material.dart';
import '../theme/app_tokens.dart';
import 'send_review_screen.dart';

class Recipient {
  final String name; final String country; final String flag;
  const Recipient(this.name, this.country, this.flag);
}

const recipients = [
  Recipient('Tawanda Moyo', 'Zimbabwe', '🇿🇼'),
  Recipient('Chiedza Ncube', 'Zimbabwe', '🇿🇼'),
  Recipient('Thabo Dube', 'South Africa', '🇿🇦'),
  Recipient('Nomusa Khumalo', 'South Africa', '🇿🇦'),
];

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({super.key});
  @override State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
  Recipient? _selected;
  final _amount = TextEditingController();
  String _search = '';

  double get _usd => double.tryParse(_amount.text) ?? 0;
  double get _fee => _usd * 0.03; // 3% demo fee
  double get _zar => (_usd - _fee) * 18.50; // demo rate

  @override Widget build(BuildContext context) {
    final filtered = recipients.where((r) => r.name.toLowerCase().contains(_search.toLowerCase())).toList();
    final valid = _selected != null && _usd >= 1;
    return Scaffold(
      appBar: AppBar(title: const Text('Send money'), leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTokens.s20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Step 1 of 2 — Recipient & amount', style: TextStyle(color: AppTokens.textSecondary, fontSize: AppTokens.caption)),
          const SizedBox(height: AppTokens.s16),
          TextField(onChanged: (v) => setState(() => _search = v), decoration: InputDecoration(hintText: 'Search recipient', prefixIcon: const Icon(Icons.search), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppTokens.radiusInput), borderSide: const BorderSide(color: AppTokens.border)))),
          const SizedBox(height: AppTokens.s16),
          ...filtered.map((r) => Card(
            color: _selected == r ? AppTokens.primary.withOpacity(0.08) : Colors.white,
            child: ListTile(
              leading: CircleAvatar(child: Text(r.flag)),
              title: Text(r.name),
              subtitle: Text(r.country),
              trailing: _selected == r ? const Icon(Icons.check_circle, color: AppTokens.primary) : null,
              onTap: () => setState(() => _selected = r),
            ),
          )),
          const SizedBox(height: AppTokens.s24),
          const Text('Amount to send (USD)', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: AppTokens.s8),
          TextField(controller: _amount, keyboardType: const TextInputType.numberWithOptions(decimal: true), onChanged: (_) => setState(() {}), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold), decoration: InputDecoration(prefixText: '\$ ', hintText: '0.00', filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppTokens.radiusInput)))),
          if (_usd >= 1) ...[
            const SizedBox(height: AppTokens.s16),
            Container(padding: const EdgeInsets.all(AppTokens.s16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(AppTokens.radiusCard), border: Border.all(color: AppTokens.border)), child: Column(children: [
              _row('You send', '\$${_usd.toStringAsFixed(2)}'),
              _row('Fee (3%)', '-\$${_fee.toStringAsFixed(2)}'),
              _row('Rate', '1 USD = 18.50 ZAR'),
              const Divider(),
              _row('Recipient gets', 'R ${_zar.toStringAsFixed(2)}', bold: true),
            ])),
          ],
          const SizedBox(height: AppTokens.s24),
          ElevatedButton(
  onPressed: valid
      ? () async {
          final success = await Navigator.push<bool>(
            context,
            MaterialPageRoute(
              builder: (_) => SendReviewScreen(
                recipient: _selected!,
                usd: _usd,
                fee: _fee,
                zar: _zar,
              ),
            ),
          );
          if (success == true && context.mounted) {
            Navigator.pop(context, {
              'name': _selected!.name,
              'amount': _usd,
            });
          }
        }
      : null,
  child: const Text('Continue'),
),
        ]),
      ),
    );
  }

  Widget _row(String l, String v, {bool bold = false}) => Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(l, style: const TextStyle(color: AppTokens.textSecondary)), Text(v, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal))]));
}