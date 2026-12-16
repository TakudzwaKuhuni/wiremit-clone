import 'package:flutter/material.dart';
import '../theme/app_tokens.dart';
import 'add_card_screen.dart';
import 'send_money_screen.dart';
import 'add_money_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _balanceVisible = true;
  int _tab = 0;
  double _balance = 2240.50;

  // Made mutable so Send Money can add to it
  final List<(String, String, String)> _activities = [
    ('Sent to T. Moyo', '- USD 120.00', 'Today'),
    ('Received from S. Chari', '+ USD 250.00', 'Yesterday'),
    ('Card top-up', '+ USD 500.00', 'Mon'),
  ];

  String get _balanceText =>
      _balanceVisible ? 'USD ${_balance.toStringAsFixed(2)}' : 'USD ••••••';

  Future<void> _openSendMoney() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(builder: (_) => const SendMoneyScreen()),
    );
    if (result != null) {
      setState(() {
        _balance -= (result['amount'] as double);
        _activities.insert(
          0,
          ('Sent to ${result['name']}', '- USD ${(result['amount'] as double).toStringAsFixed(2)}', 'Now'),
        );
        _tab = 2; // jump to Activity so they see it
      });
    }
  }

  Future<void> _openAddMoney() async {
    final added = await Navigator.push<double>(
      context,
      MaterialPageRoute(builder: (_) => const AddMoneyScreen()),
    );
    if (added != null) {
      setState(() {
        _balance += added;
        _activities.insert(0, ('Card top-up', '+ USD ${added.toStringAsFixed(2)}', 'Now'));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hi, Rudo'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
            tooltip: 'Notifications',
          ),
        ],
      ),
      body: _tab == 0
          ? _buildHome()
          : _tab == 1
              ? _buildWallet()
              : _tab == 2
                  ? _buildActivity()
                  : const Center(child: Text('Profile coming in Flow E')),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTokens.primary,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet_outlined), label: 'Wallet'),
          BottomNavigationBarItem(icon: Icon(Icons.swap_horiz), label: 'Activity'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  // ---------- HOME (your old dashboard) ----------
  Widget _buildHome() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTokens.s20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppTokens.s20),
            decoration: BoxDecoration(
              color: AppTokens.primary,
              borderRadius: BorderRadius.circular(AppTokens.radiusCard),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total balance', style: TextStyle(color: Colors.white70, fontSize: AppTokens.caption)),
                    IconButton(
                      onPressed: () => setState(() => _balanceVisible = !_balanceVisible),
                      icon: Icon(_balanceVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.s8),
                Text(_balanceText, style: const TextStyle(color: Colors.white, fontSize: AppTokens.display, fontWeight: FontWeight.w700)),
                const SizedBox(height: AppTokens.s16),
                Row(
                  children: [
                    Expanded(child: ElevatedButton(onPressed: _openSendMoney, child: const Text('Send money'))),
                    const SizedBox(width: AppTokens.s12),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _openAddMoney,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: AppTokens.s12),
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Colors.white),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTokens.radiusInput)),
                        ),
                        child: const Text('Add money'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTokens.s24),
          const Text('My wallet', style: TextStyle(fontSize: AppTokens.heading, fontWeight: FontWeight.w600)),
          const SizedBox(height: AppTokens.s12),
          _walletCard(),
          const SizedBox(height: AppTokens.s24),
          const Text('Recent activity', style: TextStyle(fontSize: AppTokens.heading, fontWeight: FontWeight.w600)),
          const SizedBox(height: AppTokens.s12),
          ..._activities.take(3).map((a) => _activityTile(a)),
          TextButton(onPressed: () => setState(() => _tab = 2), child: const Text('See all activity')),
        ],
      ),
    );
  }

  Widget _walletCard() {
    return Container(
      padding: const EdgeInsets.all(AppTokens.s16),
      decoration: BoxDecoration(
        color: AppTokens.surface,
        borderRadius: BorderRadius.circular(AppTokens.radiusCard),
        border: Border.all(color: AppTokens.border),
      ),
      child: Row(
        children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(color: AppTokens.primaryLight, borderRadius: BorderRadius.circular(AppTokens.radiusInput)),
            child: const Icon(Icons.credit_card, color: AppTokens.primary),
          ),
          const SizedBox(width: AppTokens.s12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Visa •••• 4417', style: TextStyle(fontSize: AppTokens.body, fontWeight: FontWeight.w600)),
                Text('Expires 12/28', style: TextStyle(color: AppTokens.textSecondary, fontSize: AppTokens.caption)),
              ],
            ),
          ),
          TextButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddCardScreen())),
            child: const Text('Add card'),
          ),
        ],
      ),
    );
  }

  Widget _activityTile((String, String, String) a) {
    return Card(
      elevation: 0,
      color: AppTokens.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTokens.radiusCard), side: const BorderSide(color: AppTokens.border)),
      child: ListTile(
        title: Text(a.$1),
        subtitle: Text(a.$3),
        trailing: Text(a.$2, style: TextStyle(fontWeight: FontWeight.w600, color: a.$2.startsWith('+') ? AppTokens.success : AppTokens.textPrimary)),
      ),
    );
  }

  // ---------- WALLET TAB ----------
  Widget _buildWallet() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTokens.s20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Balance: $_balanceText', style: const TextStyle(fontSize: AppTokens.heading, fontWeight: FontWeight.w600)),
          const SizedBox(height: AppTokens.s16),
          _walletCard(),
          const SizedBox(height: AppTokens.s16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(onPressed: _openAddMoney, child: const Text('Add money')),
          ),
        ],
      ),
    );
  }

  // ---------- ACTIVITY TAB ----------
  Widget _buildActivity() {
    return ListView(
      padding: const EdgeInsets.all(AppTokens.s20),
      children: [
        const Text('Recent activity', style: TextStyle(fontSize: AppTokens.heading, fontWeight: FontWeight.w600)),
        const SizedBox(height: AppTokens.s12),
        ..._activities.map((a) => _activityTile(a)),
      ],
    );
  }
}