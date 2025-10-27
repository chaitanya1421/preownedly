import 'package:flutter/material.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const CarBuySellApp());
}

class CarBuySellApp extends StatelessWidget {
  const CarBuySellApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Car Buy & Sell',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const MainScreen(),
    );
  }
}
