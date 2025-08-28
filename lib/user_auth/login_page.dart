import 'dart:ui';

import 'package:final_project/homepage/homepage.dart';
import 'package:final_project/service/service_auth.dart';
import 'package:final_project/user_auth/signup_page.dart';
import 'package:final_project/utils/constant/coustom_container_two.dart';
import 'package:final_project/utils/constant/coustom_widget.dart';
import 'package:final_project/utils/constant/fonts.dart';
import 'package:final_project/providers/login_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoginProvider(),
      child: const _LoginBody(),
    );
  }
}

class _LoginBody extends StatelessWidget {
  const _LoginBody({super.key});

  @override
  Widget build(BuildContext context) {
    final loginProvider = Provider.of<LoginProvider>(context);

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      backgroundColor: Colors.grey[100],
      body: Stack(
        children: [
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: SingleChildScrollView(
                child: CustomGlassContainer(
                  margin: const EdgeInsets.all(5),
                  padding: const EdgeInsets.all(0),
                  // decoration: BoxDecoration(
                  //   color: Colors.white,
                  //   borderRadius: BorderRadius.circular(24),
                  //   boxShadow: const [
                  //     BoxShadow(
                  //       color: Colors.black12,
                  //       blurRadius: 16,
                  //       offset: Offset(0, 8),
                  //     ),
                  //   ],
                  // ),
                  child: Padding(
                    padding: const EdgeInsets.all(25.0),
                    child: Form(
                      key: loginProvider.formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 30),
                          const Text(
                            'Sign In',
                            style: TextStyle(
                              fontFamily: AppFonts.appfonts,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            "Hi! Welcome back, you've been missed",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontFamily: AppFonts.appfonts,
                                fontWeight: FontWeight.bold,
                                fontSize: 10),
                          ),
                          const SizedBox(height: 20),

                          /// Email
                          CustomTextField(
                            label: 'Email',
                            keyboardType: TextInputType.emailAddress,
                            controller: loginProvider.emailController,
                            focusNode: FocusNode(),
                            prefixIcon: const Icon(Icons.email),
                            autofillHints: const [AutofillHints.email],
                            validator: (value) =>
                                value == null || !value.contains('@')
                                    ? "Enter a valid email"
                                    : null,
                          ),

                          const SizedBox(height: 20),

                          /// Password
                          CustomTextField(
                            label: 'Password',
                            controller: loginProvider.passwordController,
                            focusNode: FocusNode(),
                            keyboardType: TextInputType.visiblePassword,
                            obscureText: true,
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: const Icon(Icons.lock),
                            validator: (value) =>
                                value == null || value.length < 6
                                    ? "Enter valid password"
                                    : null,
                          ),

                          // const SizedBox(height: 10),

                          /// Forgot Password
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {
                                // Forgot password logic here
                              },
                              child: const Text(
                                'Forgot Password?',
                                style: TextStyle(fontFamily: AppFonts.appfonts),
                              ),
                            ),
                          ),
                          // const SizedBox(height: 10),

                          /// Login Button
                          SizedBox(
                            width: double.infinity,
                            child: CustomButton(
                                label: 'Login',
                                onPressed: () async {
                                  if (loginProvider.validateForm()) {
                                    try {
                                      final userCredential =
                                          await AuthService().signin(
                                        email: loginProvider
                                            .emailController.text
                                            .trim(),
                                        password: loginProvider
                                            .passwordController.text
                                            .trim(),
                                      );

                                      // If successful
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                            content: Text("Login successful")),
                                      );

                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const HomePage()),
                                      );
                                    } catch (e) {
                                      // If failed
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                            content: Text(
                                                "Login failed: ${e.toString()}")),
                                      );
                                    }
                                  }
                                }),
                          ),
                          const SizedBox(height: 10),

                          /// Signup Link
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Don't have an account?",
                                style: TextStyle(fontFamily: AppFonts.appfonts),
                              ),
                              const SizedBox(width: 5),
                              TextButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const SignupPage()),
                                  );
                                },
                                child: const Text(
                                  'Signup',
                                  style:
                                      TextStyle(fontFamily: AppFonts.appfonts),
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
            ),
          ),
        ],
      ),
    );
  }
}
