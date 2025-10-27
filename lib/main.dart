import 'package:cheese/home/home.dart';
import 'package:flutter/material.dart';
import 'cheese_type/type/cheese_type.dart';

void main() {
  runApp(const CheeseApp());
}

class CheeseApp extends StatelessWidget {
  const CheeseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cheese Navigator',
      theme: ThemeData(
        primarySwatch: Colors.amber,
      ),
      home: const HomePage(),
    );
  }
}