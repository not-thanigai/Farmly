// import 'package:farmly/screens/retailer/retailer_home_screen.dart';
// import 'package:farmly/theme/app_theme.dart';
import 'package:farmly/screens/retailer/retailer_home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      // theme: ThemeData(),
      home: RetailerHome(),
    );
  }
}

