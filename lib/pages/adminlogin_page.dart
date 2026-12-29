import 'package:findback/admin_bottom_pages%20/admin_dashboard_page.dart';
import 'package:findback/bottom_pages/dashboard_page.dart';
import 'package:findback/pages/login_page.dart';
import 'package:findback/widget/my_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AdminloginPage extends StatefulWidget {
  const AdminloginPage({super.key});

  @override
  State<AdminloginPage> createState() => _AdminloginPageState();
}

class _AdminloginPageState extends State<AdminloginPage> {
  //variable declare
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _globalkey = GlobalKey<FormState>();
  bool isObscure = true;
  bool rememberMe = false;
  final _gap = const SizedBox(height: 8);

  //colors
  static const Color _brandPurple = Color(0xFF6B4272);

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  //admin login function
  void _adminlogin() {
    if (!_globalkey.currentState!.validate()) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const AdminDashboardPage()),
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
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/logo.jpg',
                        width: 30,
                        height: 30,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "FindBack",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: .bold,
                          color: _brandPurple,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    "Admin Portal.\nManage reports.",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: .bold,
                      height: 1.15,
                      color: Color(0xFF1E1E1E),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Sign in with your admin credentials.",
                    style: TextStyle(fontSize: 15, color: Color(0xFF666666)),
                  ),
                  const SizedBox(height: 24),

                  //email
                  const Text(
                    "Admin email",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF333333),
                    ),
                  ),
                  _gap,
                  TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: "admin@softwarica.edu",
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: Color(0xFFD9D9D9)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: _brandPurple),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please enter admin email";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  //password
                  const Text(
                    "Password",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF333333),
                    ),
                  ),
                  _gap,
                  TextFormField(
                    controller: passwordController,
                    obscureText: isObscure,
                    decoration: InputDecoration(
                      hintText: "••••••••••••",
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isObscure = !isObscure;
                          });
                        },
                        icon: Icon(
                          isObscure ? Icons.visibility_off : Icons.visibility,
                          color: const Color(0xFF888888),
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: Color(0xFFD9D9D9)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: _brandPurple),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please enter password";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),

                  //remember me and forgot password
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: rememberMe,
                            activeColor: _brandPurple,
                            onChanged: (value) {
                              setState(() {
                                rememberMe = value ?? false;
                              });
                            },
                          ),
                          const Text(
                            "Remember me",
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF666666),
                            ),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "Forgot Password?",
                          style: TextStyle(fontSize: 14, color: _brandPurple),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 50),

                  //login button
                  MyButtonWidget(text: "Login", onPressed: _adminlogin),
                  const SizedBox(height: 16),

                  //create account link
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
                      child: Text(
                        "Back to member SignIn",
                        style: TextStyle(
                          color: _brandPurple,
                          fontWeight: FontWeight.w600,
                        ),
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
