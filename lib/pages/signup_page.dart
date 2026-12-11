

import 'package:findback/pages/adminlogin_page.dart';
import 'package:findback/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SignupPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  //variable declare
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final _globalkey = GlobalKey<FormState>();
  bool isEducation = true;
  bool isObscurePassword = true;
  bool isObscureConfirm = true;
  bool agreeTerms = false;

  String selectedSchool = "Softwarica College";
  String? selectedCampus;

  final List<String> schools = [
    "Softwarica College",
    "Sunway College",
    "Islington College",
  ];

  final List<String> campuses = [
    "Dillibazar Campus",
    "Maitidevi Campus",
    "Kathmandu Main",
  ];

  final _gap = const SizedBox(height: 8);

  //colors
  static const Color _brandPurple = Color(0xFF6B4272);
  static const Color _adminCardBg = Color(0xFFF1ECF3);

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  //signup function
  void _signUp() {
    if (!_globalkey.currentState!.validate()) return;
    if (!agreeTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please agree to the Terms of use and Privacy Policy"),
        ),
      );
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _globalkey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "JOIN YOUR ORGANIZATION",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.4,
                      color: _brandPurple,
                    ),
                  ),
                  _gap,
                  const Text(
                    "Create your account",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: .bold,
                      color: Color(0xFF1E1E1E),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Choose your community. Keep good things connected.",
                    style: TextStyle(fontSize: 14, color: Color(0xFF666666)),
                  ),
                  const SizedBox(height: 16),
                  const Divider(height: 1, color: Color(0xFFE5E5E5)),
                  const SizedBox(height: 14),

                  //organization type tabs
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isEducation = true;
                          });
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isEducation
                                  ? "Education · Selected"
                                  : "Education",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: isEducation
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: isEducation
                                    ? _brandPurple
                                    : const Color(0xFF666666),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              width: 125,
                              height: 2,
                              color: isEducation
                                  ? _brandPurple
                                  : Colors.transparent,
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isEducation = false;
                          });
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              !isEducation
                                  ? "Workplace · Selected"
                                  : "Workplace · Employee",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: !isEducation
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: !isEducation
                                    ? _brandPurple
                                    : const Color(0xFF666666),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              width: 135,
                              height: 2,
                              color: !isEducation
                                  ? _brandPurple
                                  : Colors.transparent,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 1, color: Color(0xFFE5E5E5)),
                  const SizedBox(height: 16),

                  //school & campus dropdowns
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isEducation
                                  ? "School / college / universities"
                                  : "Company / organization",
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: .bold,
                                color: Color(0xFF1E1E1E),
                              ),
                            ),
                            _gap,
                            DropdownButtonFormField<String>(
                              value: selectedSchool,
                              isExpanded: true,
                              icon: const Icon(
                                Icons.keyboard_arrow_down,
                                size: 20,
                                color: Color(0xFF666666),
                              ),
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF666666),
                              ),
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 12,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD9D9D9),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                  borderSide: BorderSide(color: _brandPurple),
                                ),
                              ),
                              items: schools
                                  .map(
                                    (item) => DropdownMenuItem(
                                      value: item,
                                      child: Text(
                                        item,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) {
                                setState(() {
                                  selectedSchool = value!;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isEducation
                                  ? "Campus / location"
                                  : "Office / location",
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: .bold,
                                color: Color(0xFF1E1E1E),
                              ),
                            ),
                            _gap,
                            DropdownButtonFormField<String>(
                              value: selectedCampus,
                              isExpanded: true,
                              hint: const Text(
                                "Select campus",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF666666),
                                ),
                              ),
                              icon: const Icon(
                                Icons.keyboard_arrow_down,
                                size: 20,
                                color: Color(0xFF666666),
                              ),
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF666666),
                              ),
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 12,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD9D9D9),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                  borderSide: BorderSide(color: _brandPurple),
                                ),
                              ),
                              items: campuses
                                  .map(
                                    (item) => DropdownMenuItem(
                                      value: item,
                                      child: Text(
                                        item,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) {
                                setState(() {
                                  selectedCampus = value;
                                });
                              },
                              validator: (value) {
                                if (value == null) {
                                  return "Select campus";
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  //membership info text
                  Text(
                    "Membership: Student · Education organization Workplace: Company / office · Employee membership",
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.4,
                      color: _brandPurple,
                    ),
                  ),
                  const SizedBox(height: 16),

                  //full name & organization email
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Full name",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: .bold,
                                color: Color(0xFF1E1E1E),
                              ),
                            ),
                            _gap,
                            TextFormField(
                              controller: fullNameController,
                              decoration: InputDecoration(
                                hintText: "Abc Xyz",
                                hintStyle: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF777777),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 14,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD9D9D9),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                  borderSide: BorderSide(color: _brandPurple),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Enter full name";
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Organization email",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: .bold,
                                color: Color(0xFF1E1E1E),
                              ),
                            ),
                            _gap,
                            TextFormField(
                              controller: emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                hintText: "abc@softwarica.edu",
                                hintStyle: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF777777),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 14,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD9D9D9),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                  borderSide: BorderSide(color: _brandPurple),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Enter email";
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  //password & confirm password
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Password",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: .bold,
                                color: Color(0xFF1E1E1E),
                              ),
                            ),
                            _gap,
                            TextFormField(
                              controller: passwordController,
                              obscureText: isObscurePassword,
                              decoration: InputDecoration(
                                hintText: "••••••••••••",
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 14,
                                ),
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      isObscurePassword = !isObscurePassword;
                                    });
                                  },
                                  icon: Icon(
                                    isObscurePassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    size: 18,
                                    color: const Color(0xFF666666),
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD9D9D9),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                  borderSide: BorderSide(color: _brandPurple),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.length < 8) {
                                  return "Min 8 chars";
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Confirm password",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: .bold,
                                color: Color(0xFF1E1E1E),
                              ),
                            ),
                            _gap,
                            TextFormField(
                              controller: confirmPasswordController,
                              obscureText: isObscureConfirm,
                              decoration: InputDecoration(
                                hintText: "••••••••••••",
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 14,
                                ),
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      isObscureConfirm = !isObscureConfirm;
                                    });
                                  },
                                  icon: Icon(
                                    isObscureConfirm
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    size: 18,
                                    color: const Color(0xFF666666),
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD9D9D9),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: .circular(12),
                                  borderSide: BorderSide(color: _brandPurple),
                                ),
                              ),
                              validator: (value) {
                                if (value != passwordController.text) {
                                  return "Not matching";
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  _gap,
                  const Text(
                    "Atleast 8 characters, a number and a special character.",
                    style: TextStyle(fontSize: 11, color: Color(0xFF777777)),
                  ),
                  const SizedBox(height: 10),

                  //terms checkbox
                  Row(
                    children: [
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: Checkbox(
                          value: agreeTerms,
                          activeColor: _brandPurple,
                          onChanged: (value) {
                            setState(() {
                              agreeTerms = value ?? false;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          "I agree to the Terms of Use and Privacy Policy.",
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF666666),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  //create account button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _brandPurple,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: .circular(14),
                        ),
                      ),
                      onPressed: _signUp,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.arrow_forward, size: 18),
                          SizedBox(width: 8),
                          Text(
                            "Create Account",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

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
                              text: "Login",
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
                  const SizedBox(height: 18),

                  //admin invitation card
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AdminloginPage(),
                        ),
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: _adminCardBg,
                        borderRadius: .circular(14),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.verified_user_outlined,
                            color: _brandPurple,
                            size: 22,
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Have an admin invitation? Accept invitation",
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: .bold,
                                    color: Color(0xFF1E1E1E),
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "Invitation only. Your organization assigns permissions; no public Admin signup.",
                                  style: TextStyle(
                                    fontSize: 12,
                                    height: 1.35,
                                    color: Color(0xFF666666),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  _gap,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
