import 'package:flutter/material.dart';
import 'landing.dart';

void main() {
  runApp(RubberGuardApp());
}

class RubberGuardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "RubberGuard",
      home: LandingPage(),
    );
  }
}