import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'screens/login_screen.dart';

void main() => runApp(const TanamKuApp());

class TanamKuApp extends StatelessWidget {
  const TanamKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TanamKu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home:  LoginScreen(),
    );
  }
}