import 'package:findback/pages/splash_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class my_findback extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreenPage(),
    );
  }
}
