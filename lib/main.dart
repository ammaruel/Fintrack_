import 'package:fintrack/home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const FinanceApp());
}

class FinanceApp extends StatelessWidget {
  const FinanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fintrack',
      theme: ThemeData(
        primaryColor: const Color(0xFF008C8C),
        fontFamily: 'OpenSans',
      ),
      home: HomePage(),
    );
  }
}


