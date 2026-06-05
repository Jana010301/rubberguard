import 'package:flutter/material.dart';
import 'login.dart';

void main() {
  runApp(RubberGuardApp());
}

class RubberGuardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}