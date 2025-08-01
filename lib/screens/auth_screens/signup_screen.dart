import 'package:fithigh/screens/all_navs/all_navs.dart';
import 'package:fithigh/screens/auth_screens/signin_screen.dart';
import 'package:fithigh/screens/onboarding_screens/aall_onboarding_page.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_input_field.dart';
import '../../widgets/app_icon.dart';
import '../../theme/colors.dart';
import 'package:fithigh/utils/images.dart';
import 'package:fithigh/utils/extensions.dart';

class SignupScreen extends StatefulWidget {
  static const String routeName = '/signupScreen';
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  bool showPassword = false;
  bool showConfirmPassword = false;

  @override
  void initState() {
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            YMargin(32.h),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 24.w,
              ).add(EdgeInsets.only(top: 32.h)),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    AppText(
                      'Create an account to start your free\nhealth tracking plan',
                      18.sp,
                      7,
                      align: TextAlign.center,
                      color: AppColors.buttonColor,
                    ),
                    YMargin(32.h),
                    AppInputField(
                      hintText: 'Enter your first name',
                      controller: firstNameController,
                      onChanged: (val) {
                        setState(() {
                          val = val.trim();
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your first name';
                        }
                        return null;
                      },
                    ),
                    AppInputField(
                      hintText: 'Enter your last name',
                      onChanged: (val) {
                        setState(() {
                          val = val.trim();
                        });
                      },
                      controller: lastNameController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your last name';
                        }
                        return null;
                      },
                    ),
                    AppInputField(
                      hintText: 'Enter your email',
                      controller: emailController,
                      onChanged: (val) {
                        setState(() {
                          val = val.trim();
                        });
                      },
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                          return 'Please enter a valid email address';
                        }
                        return null;
                      },
                    ),
                    AppInputField(
                      hintText: 'Create password',
                      controller: passwordController,
                      onChanged: (val) {
                        setState(() {
                          val = val.trim();
                        });
                      },
                      obscureText: !showPassword,
                      validator: (val) {
                        return switch ((val ?? "").length > 4) {
                          false => switch ((val ?? "").isEmpty) {
                            true => "Pasword field is required",
                            _ => "Passwod must be a minimum of 5 characters",
                          },
                          _ => null,
                        };
                      },
                      suffixIcon: GestureDetector(
                        onTap:
                            () => setState(() => showPassword = !showPassword),
                        child: AppIcon(
                          showPassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: AppColors.grey2,
                          size: 22.sp,
                        ),
                      ),
                    ),
                    AppInputField(
                      hintText: 'Confirm password',
                      controller: confirmPasswordController,
                      onChanged: (val) {
                        setState(() {
                          val = val.trim();
                        });
                      },
                      obscureText: !showConfirmPassword,
                      validator: (val) {
                        return switch (val != passwordController.text) {
                          true => "Password doesn't match",
                          _ => null,
                        };
                      },
                      suffixIcon: GestureDetector(
                        onTap:
                            () => setState(
                              () => showConfirmPassword = !showConfirmPassword,
                            ),
                        child: AppIcon(
                          showConfirmPassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: AppColors.grey2,
                          size: 22.sp,
                        ),
                      ),
                    ),
                    YMargin(32.h),
                    AppButton(
                      label: 'Create account',
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.pushNamed(
                            AllOnboardingPages.routeName,
                            arguments: AllOnboardingPageArgument(
                              email: emailController.text,
                              password: passwordController.text,
                              firstName: firstNameController.text,
                              lastName: lastNameController.text,
                            ),
                          );
                        }
                      },
                      height: 60.h,
                      fontSize: 18.sp,
                      borderRadius: 32.r,
                    ),
                  ],
                ),
              ),
            ),
            YMargin(24.h),
            // 'or' divider
            Row(
              children: [
                Expanded(
                  child: Divider(color: AppColors.grey1, thickness: 1.h),
                ),
                XMargin(16.w),
                AppText('or', 14.sp, 4, color: AppColors.grey3),
                XMargin(16.w),
                Expanded(
                  child: Divider(color: AppColors.grey1, thickness: 1.h),
                ),
              ],
            ),
            YMargin(24.h),
            // Signup with Google Button using AppButton
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  AppButton(
                    onPressed: () {
                      // TODO: Implement Signup with Google logic
                    },
                    height: 60.h,
                    borderRadius: 32.r,
                    label: "",
                    color: Colors.white,
                    border: BorderSide(color: AppColors.grey1, width: 1.w),
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                      vertical: 16.h,
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          AppImage.googleIcon,
                          height: 24.sp,
                        ), // Google Icon
                        XMargin(16.w),
                        AppText(
                          'Signup with google',
                          18.sp,
                          6,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                  YMargin(16.h),
                  // Signup with Apple Button using AppButton
                  AppButton(
                    onPressed: () {
                      // TODO: Implement Signup with Apple logic
                    },
                    label: '',
                    height: 60.h,
                    borderRadius: 32.r,
                    color: Colors.black,
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                      vertical: 16.h,
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Assuming Apple icon is white or can be colored white
                        Image.asset(
                          AppImage.appleIcon,
                          height: 24.sp,
                          color: Colors.white,
                        ), // Apple Icon
                        XMargin(16.w),
                        AppText(
                          'Signup with apple',
                          18.sp,
                          6,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            YMargin(24.h),
            // Already have an account? Sign in.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  'already have an account? ',
                  16.sp,
                  4,
                  color: AppColors.grey3,
                  align: TextAlign.center,
                ),
                GestureDetector(
                  onTap: () {
                    context.pushNamedAndRemoveUntil(SigninScreen.routeName);
                  },
                  child: AppText(
                    'sign in.',
                    16.sp,
                    8,
                    color: AppColors.buttonColor,
                    align: TextAlign.center,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
