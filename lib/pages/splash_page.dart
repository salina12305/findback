import 'dart:async';

import 'package:findback/pages/onboarding1_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';


class SplashScreenPage extends StatefulWidget {
  const new({super.key});
  

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Onboarding1Page()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFAFB),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipOval(
                child: Image.asset(
                  'assets/images/logo.jpg',
                  width: 140,
                  height: 140,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "FindBack",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF755080),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Loading...",
                style: TextStyle(color: Color(0xFF755080)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
