import 'dart:ui';

import 'package:final_project/service/service_auth.dart';
import 'package:final_project/user_auth/login_page.dart';
import 'package:final_project/utils/constant/app_colors.dart';
import 'package:final_project/utils/constant/coustom_container_two.dart';
import 'package:final_project/utils/constant/coustom_widget.dart';
import 'package:final_project/utils/constant/fonts.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  DatabaseReference ref = FirebaseDatabase.instance.ref();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  bool isAgreed = false;
  // bool _obscureText = true;

  // void _togglePasswordVisibility() {
  //   setState(() {
  //     _obscureText = !_obscureText;
  //   });
  // }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      backgroundColor: Colors.grey[100],
      body: Stack(children: [
        Positioned.fill(
          child: Image.asset(
            'assets/img/BG1.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
            child: Container(color: Colors.black.withOpacity(0)),
          ),
        ),
        Center(
          child: SingleChildScrollView(
            child: CustomGlassContainer(
              margin: const EdgeInsets.all(15),
              padding: const EdgeInsets.all(10),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 10),
                    const Text(
                      'Create Account',
                      style: TextStyle(
                        fontFamily: AppFonts.appfonts,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Fill your information below or register with your social accounts",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: AppFonts.appfonts,
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(height: 10),

                    /// Name
                    CustomTextField(
                      label: "Name",
                      controller: _nameController,
                      focusNode: FocusNode(),
                      keyboardType: TextInputType.text,
                      prefixIcon: const Icon(
                        Icons.account_box,
                      ),
                      validator: (value) => value == null || value.isEmpty
                          ? "Enter a name"
                          : null,
                    ),
                    const SizedBox(height: 10),

                    /// Email
                    CustomTextField(
                      label: "Email",
                      controller: _emailController,
                      focusNode: FocusNode(),
                      keyboardType: TextInputType.text,
                      prefixIcon: const Icon(
                        Icons.email,
                      ),
                      validator: (value) =>
                          value == null || !value.contains('@')
                              ? "Enter a valid email"
                              : null,
                    ),
                    const SizedBox(height: 10),

                    /// Password
                    CustomTextField(
                      label: 'Password',
                      controller: _passwordController,
                      focusNode: FocusNode(),
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: true,
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: const Icon(Icons.lock),
                      validator: (value) => value == null || value.length < 6
                          ? "Enter valid password"
                          : null,
                    ),
                    const SizedBox(height: 10),

                    /// Phone
                    CustomTextField(
                      label: 'Phone',
                      controller: _phoneController,
                      focusNode: FocusNode(),
                      keyboardType: TextInputType.number,
                      prefixIcon: const Icon(Icons.phone),
                      validator: (value) => value == null || value.length < 10
                          ? "Enter phone numer"
                          : null,
                    ),
                    // const SizedBox(height: 10),

                    /// Terms & Conditions
                    Row(
                      children: [
                        Checkbox(
                          value: isAgreed,
                          onChanged: (value) {
                            setState(() {
                              isAgreed = value!;
                            });
                          },
                          activeColor: AppColors.appcolor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        Expanded(
                          child: RichText(
                            text: const TextSpan(
                              style: TextStyle(
                                fontFamily: AppFonts.appfonts,
                                color: Colors.black87,
                              ),
                              children: [
                                TextSpan(text: 'Agree with '),
                                TextSpan(
                                  text: 'Terms & Condition',
                                  style: TextStyle(
                                    color: AppColors.appcolor,
                                    fontWeight: FontWeight.w600,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    // const SizedBox(height: 10),

                    /// Signup Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isAgreed
                            ? () async {
                                if (_formKey.currentState!.validate()) {
                                  // Proceed with signup logic
                                  await Future.delayed(
                                      const Duration(seconds: 0));
                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (BuildContext context) =>
                                              const LoginPage()));
                                  try {
                                    await ref.child(_nameController.text).set({
                                      "name": _nameController.text,
                                      "email": _emailController.text,
                                      "password": _passwordController.text,
                                      "phone": _phoneController.text,
                                    });
                                  } catch (e) {
                                    print('Firebase error: $e');
                                  }
                                  try {
                                    await AuthService().signup(
                                        email: _emailController.text.trim(),
                                        password:
                                            _passwordController.text.trim());
                                  } catch (e) {
                                    // Show error to user
                                    print('Signup failed: $e');
                                  }
                                }
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.appcolor,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Signup',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontFamily: AppFonts.appfonts,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// Login Link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Already have an account?",
                          style: TextStyle(fontFamily: AppFonts.appfonts),
                        ),
                        const SizedBox(width: 5),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const LoginPage()),
                            );
                          },
                          child: const Text(
                            'Login',
                            style: TextStyle(fontFamily: AppFonts.appfonts),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
