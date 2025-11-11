import 'package:delivery_app/features/cart/cart_controller.dart';
import 'package:delivery_app/features/home/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => CartController())],
      child: const FoodApp(),
    ),
  );
}

class FoodApp extends StatelessWidget {
  const FoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Delivery App',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'NotoSansLao',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1EA7FF)),
        scaffoldBackgroundColor: const Color(0xFFF3F5F7),
      ),
      home: const HomePage(),
    );
  }
}
