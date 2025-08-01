import 'package:fithigh/screens/auth_screens/signin_screen.dart';
import 'package:fithigh/screens/auth_screens/signup_screen.dart';
import 'package:fithigh/utils/extensions.dart';
import 'package:fithigh/utils/images.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/app_text.dart';
import '../../widgets/app_button.dart';

class WelcomeScreen extends StatelessWidget {
  static const String routeName = '/welcomeScreen';
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDED0CB),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            YMargin(16.sp),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: AppText(
                'Health tracking\nmade easy',
                38.sp,
                8,
                align: TextAlign.center,
                color: const Color(0xFF191919),
                height: 1.1,
              ),
            ),
            YMargin(15.sp),
            Image.asset(AppImage.welcomeBeutyimages, width: 0.85.sw),
            YMargin(40.sp),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: AppText(
                'Easy and fun to follow, track and improve your health all at once',
                16.sp,
                4,
                align: TextAlign.center,
                color: Color(0xFF6B6B6B),
              ),
            ),
            YMargin(16.sp),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: AppButton(
                label: 'Create account',
                onPressed: () {
                  context.pushNamed(SignupScreen.routeName);
                },
              ),
            ),
            YMargin(16.sp),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  'already have an account? ',
                  16,
                  4,
                  color: Color(0xFF6B6B6B),
                  align: TextAlign.center,
                ),
                GestureDetector(
                  onTap: () {
                    context.pushNamed(SigninScreen.routeName);
                  },
                  child: AppText(
                    'sign in.',
                    16,
                    8,
                    color: Color(0xFF191919),
                    align: TextAlign.center,
                  ),
                ),
              ],
            ),
            const YMargin(24),
          ],
        ),
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final String imageUrl;
  final String text;
  const FeatureCard({required this.imageUrl, required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.5),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
          ),
          child: AppText(
            text,
            16,
            6,
            color: Colors.white,
            align: TextAlign.left,
          ),
        ),
      ),
    );
  }
}
