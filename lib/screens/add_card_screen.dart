import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_tokens.dart';
import '../utils/card_validators.dart';
import 'otp_screen.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});
  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  final _number = TextEditingController();
  final _expiry = TextEditingController();
  final _cvv = TextEditingController();
  final _name = TextEditingController();
  bool _terms = false;

  bool get _valid =>
      _terms &&
      CardValidators.isCardNumberValid(_number.text) &&
      CardValidators.isExpiryValid(_expiry.text) &&
      CardValidators.isCvvValid(_cvv.text) &&
      CardValidators.isNameValid(_name.text);

  InputDecoration _dec(String label, String hint) => InputDecoration(
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusInput),
          borderSide: const BorderSide(color: AppTokens.border),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add card'), leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTokens.s20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Step 1 of 2 — Card details', style: TextStyle(color: AppTokens.textSecondary, fontSize: AppTokens.caption)),
            const SizedBox(height: AppTokens.s16),
            TextField(
              controller: _number,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (v) {
                final f = CardValidators.formatCardNumber(v);
                if (f != v) { _number.value = TextEditingValue(text: f, selection: TextSelection.collapsed(offset: f.length)); }
                setState(() {});
              },
              decoration: _dec('Card number', '4242 4242 4242 4242'),
            ),
            const SizedBox(height: AppTokens.s16),
            Row(children: [
              Expanded(child: TextField(controller: _expiry, keyboardType: TextInputType.number, onChanged: (v) { final f = CardValidators.formatExpiry(v); if (f != v) { _expiry.value = TextEditingValue(text: f, selection: TextSelection.collapsed(offset: f.length)); } setState(() {}); }, decoration: _dec('Expiry', 'MM/YY'))),
              const SizedBox(width: AppTokens.s12),
              Expanded(child: TextField(controller: _cvv, keyboardType: TextInputType.number, maxLength: 3, onChanged: (_) => setState(() {}), decoration: _dec('CVV', '123'))),
            ]),
            const SizedBox(height: AppTokens.s16),
            TextField(controller: _name, textCapitalization: TextCapitalization.words, onChanged: (_) => setState(() {}), decoration: _dec('Name on card', 'Rudo Moyo')),
            const SizedBox(height: AppTokens.s16),
            Row(children: [
              Checkbox(value: _terms, onChanged: (v) => setState(() => _terms = v ?? false)),
              const Expanded(child: Text('I agree to the terms and card verification', style: TextStyle(fontSize: AppTokens.caption))),
            ]),
            const SizedBox(height: AppTokens.s24),
            ElevatedButton(
              onPressed: _valid ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => OtpScreen(last4: _number.text.substring(_number.text.length - 4)))) : null,
              child: const Text('Continue'),
            ),
            const SizedBox(height: AppTokens.s12),
            const Center(child: Text('We never store your full card number. Only last 4 digits.', style: TextStyle(color: AppTokens.textSecondary, fontSize: AppTokens.caption))),
          ],
        ),
      ),
    );
  }
}