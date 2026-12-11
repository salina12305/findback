import 'package:findback/pages/login_page.dart';
import 'package:findback/pages/onboarding3_page.dart';
import 'package:findback/widget/my_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Onboarding2Page extends StatelessWidget {
  const new({super.key});

  static const Color _brandPurple = Color(0xFF6B4272);
  static const Color _cardContainerBg = Color(0xFFF3EFF6);
  static const Color _lostBadgeBg = Color(0xFFFCE8C8);
  static const Color _lostBadgeText = Color(0xFFB5721C);
  static const Color _foundBadgeBg = Color(0xFFD5F2E3);
  static const Color _foundBadgeText = Color(0xFF217A53);
  final _gap = const SizedBox(height: 8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/logo.jpg',
                        width: 30,
                        height: 30,
                      ),
                      const Text(
                        "FindBack",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: _brandPurple,
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "SKip",
                      style: TextStyle(fontSize: 15, color: Color(0xFF4A4A4A)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _cardContainerBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                'assets/images/key.jpg',
                                height: 135,
                                width: double.infinity,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: _lostBadgeBg,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                "Matched",
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: .bold,
                                  color: _lostBadgeText,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              "Near Campus",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1E1E1E),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                'assets/images/bag.jpg',
                                height: 135,
                                width: double.infinity,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: _foundBadgeBg,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                "Verified",
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: .bold,
                                  color: _foundBadgeText,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              "Reception",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1E1E1E),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              Text(
                "FIND A MATCH",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: _brandPurple,
                ),
              ),
              _gap,
              const Text(
                "See what's nearby",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: .bold,
                  color: Color(0xFF1E1E1E),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Browse lost and found reports from your campus or workplace to spot a possible match..",
                style: TextStyle(
                  fontSize: 15,
                  height: 1.4,
                  color: Color(0xFF666666),
                ),
              ),
              const Spacer(),

              //page indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Color(0xFFD9D9D9),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 24,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _brandPurple,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Color(0xFFD9D9D9),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // continue button
              MyButtonWidget(
                text: "Continue",
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Onboarding3Page(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              //login link
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF666666),
                      ),
                      children: [
                        const TextSpan(text: "Already have an account? "),
                        TextSpan(
                          text: "Sign In",
                          style: TextStyle(
                            color: _brandPurple,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              _gap,
            ],
          ),
        ),
      ),
    );
  }
}
