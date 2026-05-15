import 'package:flutter/material.dart';
import 'auth/phone_login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ndipanik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF6B01E)),
        useMaterial3: true,
      ),
      home: const PhoneLoginPage(),
    );
  }
}
