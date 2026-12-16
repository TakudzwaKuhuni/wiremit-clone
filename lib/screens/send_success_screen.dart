import 'package:flutter/material.dart';
import '../theme/app_tokens.dart';
import 'send_money_screen.dart';

class SendSuccessScreen extends StatelessWidget {
  final Recipient recipient; final double zar;
  const SendSuccessScreen({super.key, required this.recipient, required this.zar});
  @override Widget build(BuildContext context) {
    final ref = 'WM${DateTime.now().millisecondsSinceEpoch.toString().substring(6)}';
    return Scaffold(
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.all(AppTokens.s24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.check_circle, color: AppTokens.primary, size: 88),
          const SizedBox(height: AppTokens.s20),
          const Text('Money sent! 🎉', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: AppTokens.s8),
          Text('R ${zar.toStringAsFixed(2)} to ${recipient.name}', textAlign: TextAlign.center, style: const TextStyle(fontSize: 17)),
          const SizedBox(height: AppTokens.s8),
          Text('Reference: $ref', style: const TextStyle(color: AppTokens.textSecondary)),
          const SizedBox(height: AppTokens.s32),
          ElevatedButton(onPressed: () { Navigator.popUntil(context, (r) => r.isFirst); }, child: const Text('Done')),
        ]),
      )),
    );
  }
}