import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_tokens.dart';

class OtpScreen extends StatefulWidget {
  final String last4;
  const OtpScreen({super.key, required this.last4});
  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _code = TextEditingController();
  int _seconds = 42;
  int _attempts = 0;
  String? _error;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _seconds = 42);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_seconds <= 0) { t.cancel(); setState(() {}); return; }
      setState(() => _seconds--);
    });
  }

  void _verify() {
    final code = _code.text;
    if (code == '000000') {
      _attempts++;
      if (_attempts >= 3) {
        setState(() => _error = 'Too many attempts. Please try again later.');
        return;
      }
      setState(() => _error = 'Incorrect code. ${3 - _attempts} attempts left.');
      return;
    }
    // Any other 6-digit code = success (mock)
    showDialog(context: context, barrierDismissible: false, builder: (_) => AlertDialog(
      title: const Text('Card added 🎉'),
      content: Text('Visa •••• ${widget.last4} added to your wallet.'),
      actions: [TextButton(onPressed: () { Navigator.pop(context); Navigator.pop(context); Navigator.pop(context); }, child: const Text('Done'))],
    ));
  }

  @override
  void dispose() { _timer?.cancel(); _code.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final canVerify = _code.text.length == 6 && _error != 'Too many attempts. Please try again later.';
    return Scaffold(
      appBar: AppBar(title: const Text('Verify card')),
      body: Padding(
        padding: const EdgeInsets.all(AppTokens.s20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Step 2 of 2 — Enter code', style: TextStyle(color: AppTokens.textSecondary, fontSize: AppTokens.caption)),
            const SizedBox(height: AppTokens.s16),
            const Text('We sent a 6-digit code to your phone.', style: TextStyle(fontSize: AppTokens.body)),
            const SizedBox(height: AppTokens.s8),
            const Text('Demo: any code works except 000000', style: TextStyle(color: AppTokens.textSecondary, fontSize: AppTokens.caption)),
            const SizedBox(height: AppTokens.s24),
            TextField(
              controller: _code,
              keyboardType: TextInputType.number,
              maxLength: 6,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 28, letterSpacing: 12, fontFeatures: [FontFeature.tabularFigures()]),
              onChanged: (_) => setState(() => _error = null),
              decoration: InputDecoration(counterText: '', hintText: '• • • • • •', filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppTokens.radiusInput))),
            ),
            if (_error != null) ...[
              const SizedBox(height: AppTokens.s12),
              Text(_error!, style: const TextStyle(color: AppTokens.error, fontSize: AppTokens.caption)),
            ],
            const SizedBox(height: AppTokens.s16),
            Row(children: [
              const Text('Didn\'t get a code? ', style: TextStyle(color: AppTokens.textSecondary)),
              TextButton(
                onPressed: _seconds == 0 ? () { _startTimer(); setState(() => _error = null); } : null,
                child: Text(_seconds == 0 ? 'Resend code' : 'Resend in 0:${_seconds.toString().padLeft(2, '0')}'),
              ),
            ]),
            const Spacer(),
            ElevatedButton(onPressed: canVerify ? _verify : null, child: const Text('Verify and add card')),
          ],
        ),
      ),
    );
  }
}