import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/dashboard_screen.dart';

void main() => runApp(const WiremitApp());

class WiremitApp extends StatelessWidget {
  const WiremitApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wiremit',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const DashboardScreen(),
    );
  }
}