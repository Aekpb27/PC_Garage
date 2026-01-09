import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

class PCShopApp extends StatelessWidget {
  const PCShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PC Shop',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6366F1)),
      ),
      home: const LoginScreen(),
    );
  }
}
