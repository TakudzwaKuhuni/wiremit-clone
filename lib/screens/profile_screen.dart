import 'package:flutter/material.dart';
import '../theme/app_tokens.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notifications = true;
  bool _hideBalance = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTokens.s20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppTokens.s20),
            decoration: BoxDecoration(
              color: AppTokens.surface,
              borderRadius: BorderRadius.circular(AppTokens.radiusCard),
              border: Border.all(color: AppTokens.border),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: AppTokens.primary,
                  child: Text('R', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: AppTokens.s16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Rudo Moyo', style: TextStyle(fontSize: AppTokens.heading, fontWeight: FontWeight.w600)),
                      SizedBox(height: 4),
                      Text('rudo.moyo@email.com', style: TextStyle(color: AppTokens.textSecondary, fontSize: AppTokens.caption)),
                      SizedBox(height: 4),
                      Text('Zimbabwe • Verified', style: TextStyle(color: AppTokens.success, fontSize: AppTokens.caption, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                TextButton(onPressed: () {}, child: const Text('Edit')),
              ],
            ),
          ),
          const SizedBox(height: AppTokens.s24),
          const Text('Settings', style: TextStyle(fontSize: AppTokens.heading, fontWeight: FontWeight.w600)),
          const SizedBox(height: AppTokens.s12),

          _tile(
            icon: Icons.person_outline,
            title: 'Personal info',
            subtitle: 'Name, phone, ID verification',
            onTap: () {},
          ),
          _tile(
            icon: Icons.lock_outline,
            title: 'Security',
            subtitle: 'PIN, biometrics, change password',
            onTap: () {},
          ),
          _tile(
            icon: Icons.language,
            title: 'Language',
            subtitle: 'English',
            onTap: () {},
          ),

          // Toggles
          _switchTile(
            icon: Icons.notifications_outlined,
            title: 'Push notifications',
            value: _notifications,
            onChanged: (v) => setState(() => _notifications = v),
          ),
          _switchTile(
            icon: Icons.visibility_off_outlined,
            title: 'Hide balance on Home',
            value: _hideBalance,
            onChanged: (v) => setState(() => _hideBalance = v),
          ),

          const SizedBox(height: AppTokens.s24),
          const Text('Support', style: TextStyle(fontSize: AppTokens.heading, fontWeight: FontWeight.w600)),
          const SizedBox(height: AppTokens.s12),

          _tile(icon: Icons.help_outline, title: 'Help & support', subtitle: 'FAQs, contact us', onTap: () {}),
          _tile(icon: Icons.info_outline, title: 'About Wiremit', subtitle: 'Version 1.0.0 (Demo)', onTap: () {}),

          const SizedBox(height: AppTokens.s24),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Log out?'),
                    content: const Text('Demo: logout is disabled.'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
                    ],
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                padding: const EdgeInsets.symmetric(vertical: AppTokens.s12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTokens.radiusInput)),
              ),
              child: const Text('Log out'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tile({required IconData icon, required String title, required String subtitle, required VoidCallback onTap}) {
    return Card(
      elevation: 0,
      color: AppTokens.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTokens.radiusCard), side: const BorderSide(color: AppTokens.border)),
      child: ListTile(
        leading: Icon(icon, color: AppTokens.primary),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right, size: 20),
        onTap: onTap,
      ),
    );
  }

  Widget _switchTile({required IconData icon, required String title, required bool value, required ValueChanged<bool> onChanged}) {
    return Card(
      elevation: 0,
      color: AppTokens.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTokens.radiusCard), side: const BorderSide(color: AppTokens.border)),
      child: SwitchListTile(
        secondary: Icon(icon, color: AppTokens.primary),
        title: Text(title),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}