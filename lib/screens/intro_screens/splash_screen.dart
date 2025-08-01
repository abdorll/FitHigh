import 'package:fithigh/screens/intro_screens/welcome_screen.dart';
import 'package:fithigh/utils/app_consts.dart';
import 'package:fithigh/utils/extensions.dart';
import 'package:fithigh/utils/images.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 2), () {
      if (context.mounted) {
        context.pushNamedAndRemoveUntil(WelcomeScreen.routeName);
      }
    });
    return Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppImage.logo, height: 50.sp),
            XMargin(5.sp),
            Text(
              AppConsts.appName,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
