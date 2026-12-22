import 'package:flutter/material.dart';
import 'package:tip_splitter/tip_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: TipScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
