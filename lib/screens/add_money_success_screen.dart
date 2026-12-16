import 'package:flutter/material.dart';
import '../theme/app_tokens.dart';

class AddMoneySuccessScreen extends StatelessWidget {
  final double amount; final String card;
  const AddMoneySuccessScreen({super.key, required this.amount, required this.card});
  @override Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.all(AppTokens.s24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.check_circle, color: AppTokens.primary, size: 88),
          const SizedBox(height: AppTokens.s20),
          const Text('Money added! 🎉', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: AppTokens.s8),
          Text('\$${amount.toStringAsFixed(2)} added from $card', textAlign: TextAlign.center, style: const TextStyle(fontSize: 17)),
          const SizedBox(height: AppTokens.s32),
          ElevatedButton(onPressed: () => Navigator.pop(context, amount), child: const Text('Done')),
        ]),
      )),
    );
  }
}