import 'package:flutter/material.dart';
import '../theme/app_tokens.dart';
import 'send_money_screen.dart';
import 'send_success_screen.dart';

class SendReviewScreen extends StatelessWidget {
  final Recipient recipient; final double usd; final double fee; final double zar;
  const SendReviewScreen({super.key, required this.recipient, required this.usd, required this.fee, required this.zar});
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Review & send')),
      body: Padding(
        padding: const EdgeInsets.all(AppTokens.s20),
        child: Column(children: [
          const Text('Step 2 of 2 — Confirm', style: TextStyle(color: AppTokens.textSecondary, fontSize: AppTokens.caption)),
          const SizedBox(height: AppTokens.s24),
          CircleAvatar(radius: 36, child: Text(recipient.flag, style: const TextStyle(fontSize: 28))),
          const SizedBox(height: AppTokens.s12),
          Text(recipient.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text(recipient.country),
          const SizedBox(height: AppTokens.s24),
          Container(padding: const EdgeInsets.all(AppTokens.s16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(AppTokens.radiusCard), border: Border.all(color: AppTokens.border)), child: Column(children: [
            _row('You send', '\$${usd.toStringAsFixed(2)}'),
            _row('Fee', '-\$${fee.toStringAsFixed(2)}'),
            _row('Recipient gets', 'R ${zar.toStringAsFixed(2)}'),
            _row('Delivery', 'Instant • Mobile Money'),
          ])),
          const Spacer(),
          ElevatedButton(
  onPressed: () async {
    final success = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => SendSuccessScreen(recipient: recipient, zar: zar),
      ),
    );
    if (success == true && context.mounted) {
      Navigator.pop(context, true);
    }
  },
  child: const Text('Confirm & send'),
),
          const SizedBox(height: AppTokens.s8),
          const Text('Demo: no real money is sent.', style: TextStyle(color: AppTokens.textSecondary, fontSize: AppTokens.caption)),
        ]),
      ),
    );
  }
  Widget _row(String l, String v) => Padding(padding: const EdgeInsets.symmetric(vertical: 6), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(l, style: const TextStyle(color: AppTokens.textSecondary)), Text(v, style: const TextStyle(fontWeight: FontWeight.w600))]));
}