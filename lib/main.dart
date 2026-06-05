import 'package:flutter/material.dart';
import 'package:now/screens/home_screen.dart';

void main() {
  runApp(const NowNews());
}
class NowNews extends StatelessWidget {
  const NowNews({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Now',
      home: HomeScreen(),
    );
  }
}
