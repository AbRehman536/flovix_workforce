import 'package:flovix_workforce/presentations/views/home/home_screen.dart';
import 'package:flovix_workforce/presentations/widgets/button.dart';
import 'package:flovix_workforce/presentations/widgets/text_field.dart';
import 'package:flovix_workforce/utils/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../infrastructure/services/auth.dart';
import '../../../utils/app_colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  bool isPasswordObscured = true;

  String? emailError;
  String? passwordError;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // =========================
  // Email Validation
  // =========================
  String? validateEmail(String email) {
    if (email.isEmpty) {
      return "Email is required";
    }

    final emailRegex = RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    );

    if (!emailRegex.hasMatch(email)) {
      return "Enter a valid email address";
    }

    return null;
  }

  // =========================
  // Password Validation
  // =========================
  String? validatePassword(String password) {
    if (password.isEmpty) {
      return "Password is required";
    }

    if (password.length < 6) {
      return "Password must be at least 6 characters";
    }

    return null;
  }

  // =========================
  // Login Function
  // =========================
  Future<void> login() async {
    FocusScope.of(context).unfocus();

    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    setState(() {
      emailError = validateEmail(email);
      passwordError = validatePassword(password);
    });

    // Stop if validation fails
    if (emailError != null || passwordError != null) {
      return;
    }

    try {
      setState(() {
        isLoading = true;
      });

      final result = await AuthService().loginUser(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (!mounted) return;

      if (result.status == true) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const HomeScreen(),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst("Exception: ", ""),
          ),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // =========================
            // Top Header
            // =========================
            Container(
              width: double.infinity,
              height: 150.h,
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  top: 50.sp,
                  bottom: 10.sp,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      AssetsConstants.loginLogo,
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "WORKFORCE",
                      style: TextStyle(
                        color: AppColors.whiteColor.withOpacity(0.9),
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // =========================
            // Login Content
            // =========================
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 18.w,
              ),
              child: Column(
                children: [
                  SizedBox(height: 20.h),

                  // =========================
                  // Login + Language
                  // =========================
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 30.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.secondaryColor
                              .withOpacity(0.2),
                          borderRadius:
                          BorderRadius.circular(20.r),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 6.h,
                            horizontal: 12.sp,
                          ),
                          child: Row(
                            children: [
                              Text(
                                "English",
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color:
                                  AppColors.primaryColor,
                                ),
                              ),
                              SizedBox(width: 3.w),
                              Icon(
                                Icons.keyboard_arrow_down_sharp,
                                size: 15.sp,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),

                  // =========================
                  // Email
                  // =========================
                  CustomTextField(
                    controller: emailController,
                    label: "Email",
                    hintText: "abdullah@gmail.com",
                    prefixIcon: const Icon(
                      Icons.email_outlined,
                    ),
                    errorText: emailError,
                  ),

                  SizedBox(height: 15.h),

                  // =========================
                  // Password
                  // =========================
                  CustomTextField(
                    controller: passwordController,
                    label: "Password",
                    hintText: "************",
                    prefixIcon: const Icon(
                      Icons.lock_open_outlined,
                    ),
                    obscureText: isPasswordObscured,
                    errorText: passwordError,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isPasswordObscured =
                          !isPasswordObscured;
                        });
                      },
                      icon: Icon(
                        isPasswordObscured
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                    ),
                  ),

                  SizedBox(height: 40.h),

                  // =========================
                  // Login Button
                  // =========================
                  CustomButton(
                    text: isLoading ? "Loading..." : "Login",
                    onPressed: isLoading
                        ? null
                        : () async {
                      FocusScope.of(context).unfocus();

                      setState(() {
                        isLoading = true;
                      });

                      try {
                        final result = await AuthService().loginUser(
                          email: emailController.text.trim(),
                          password: passwordController.text.trim(),
                        );

                        if (!mounted) return;

                        if (result.status == true) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const HomeScreen(),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                result.message ?? "Login failed",
                              ),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      } catch (e) {
                        if (!mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            behavior: SnackBarBehavior.floating,
                            margin: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 20.h,
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 14.h,
                            ),
                            backgroundColor: Colors.white,
                            elevation: 6,
                            duration: const Duration(seconds: 3),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              side: BorderSide(
                                color: Colors.red.withOpacity(0.15),
                              ),
                            ),

                            content: Row(
                              children: [
                                Container(
                                  height: 38.h,
                                  width: 38.w,
                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.error_outline,
                                    color: Colors.red,
                                    size: 22.sp,
                                  ),
                                ),

                                SizedBox(width: 12.w),

                                Expanded(
                                  child: Text(
                                    e.toString().replaceFirst(
                                      "Exception: ",
                                      "",
                                    ),
                                    style: TextStyle(
                                      color: Colors.black87,
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),

                                SizedBox(width: 8.w),

                                GestureDetector(
                                  onTap: () {
                                    ScaffoldMessenger.of(context)
                                        .hideCurrentSnackBar();
                                  },
                                  child: Icon(
                                    Icons.close,
                                    color: Colors.grey,
                                    size: 20.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        );
                      } finally {
                        if (mounted) {
                          setState(() {
                            isLoading = false;
                          });
                        }
                      }
                    },
                  ),

                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}