import 'package:fithigh/controllers/auth_controllers/signin_controller.dart';
import 'package:fithigh/screens/all_navs/all_navs.dart';
import 'package:fithigh/screens/auth_screens/signup_screen.dart';
import 'package:fithigh/utils/extensions.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_input_field.dart';
import '../../widgets/app_icon.dart';
import '../../theme/colors.dart';
import 'package:fithigh/utils/images.dart';

class SigninScreen extends ConsumerStatefulWidget {
  static const String routeName = '/signinScreen';
  const SigninScreen({super.key});

  @override
  ConsumerState<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends ConsumerState<SigninScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool showPassword = false;

  @override
  Widget build(BuildContext context) {
    if (context.mounted) {
      ref.handleToast(
        context: context,
        provider: signinControllerProvider,
        onSuccess: () {
          context.showSuccess("Signin successful", context);
          context.pushNamedAndRemoveUntil(AllNavs.routeName);
        },
      );
    }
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
              child: Column(
                children: [
                  AppText(
                    'Signin to your account to start your free\nhealth tracking plan',
                    18.sp,
                    7,
                    align: TextAlign.center,
                    color: AppColors.buttonColor,
                  ),
                  YMargin(32.h),
                  AppInputField(
                    hintText: 'Enter your email',
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  AppInputField(
                    hintText: 'Enter password',
                    controller: passwordController,
                    obscureText: !showPassword,
                    suffixIcon: GestureDetector(
                      onTap: () => setState(() => showPassword = !showPassword),
                      child: AppIcon(
                        showPassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.grey2,
                        size: 22.sp,
                      ),
                    ),
                  ),
                  YMargin(32.h),
                  AppButton(
                    label: 'Signin to account',
                    onPressed: () {
                      ref
                          .read(signinControllerProvider.notifier)
                          .signin(
                            email: emailController.text,
                            password: passwordController.text,
                          );
                    },
                    height: 60.h,
                    fontSize: 18.sp,
                    borderRadius: 32.r,
                  ),
                ],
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
                          'Signin with google',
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
                          'Signin with apple',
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
                  "don't have an account? ",
                  16.sp,
                  4,
                  color: AppColors.grey3,
                  align: TextAlign.center,
                ),
                GestureDetector(
                  onTap: () {
                    context.pushNamed(SignupScreen.routeName);
                  },
                  child: AppText(
                    'sign up.',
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
