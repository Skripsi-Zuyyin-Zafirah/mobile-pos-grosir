import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/main_layout.dart';
import 'features/auth/screens/login_screen.dart';

void main() {
  runApp(const GrosirProApp());
}

class GrosirProApp extends StatelessWidget {
  const GrosirProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grosir Pro Ledger',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/dashboard': (context) => const MainLayout(),
      },
    );
  }
}
