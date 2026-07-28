import 'package:flutter/material.dart';

import 'screens/store_front_page.dart';

void main() => runApp(const CoffeeShopApp());

class CoffeeShopApp extends StatelessWidget {
  const CoffeeShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Brew & Bean',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7B4B2A),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF8F1),
      ),
      home: const StoreFrontPage(),
    );
  }
}
