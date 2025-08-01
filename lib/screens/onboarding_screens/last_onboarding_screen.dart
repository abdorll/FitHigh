import 'package:fithigh/utils/images.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/app_text.dart';
import '../../theme/colors.dart';

class LastOnboardingScreen extends StatelessWidget {
  final VoidCallback? onFinish;
  const LastOnboardingScreen({super.key, this.onFinish});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(AppImage.healthyJourney, width: 1.sw, fit: BoxFit.contain),
        AppText(
          'You are set to start your healthy journey',
          33.sp,
          8,
          align: TextAlign.center,
          color: AppColors.buttonColor,
        ),
        YMargin(10.sp),
      ],
    );
  }
}
