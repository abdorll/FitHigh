import 'package:fithigh/screens/challenge_nav/create_personal_challenge.dart';
import 'package:fithigh/utils/extensions.dart';
import 'package:fithigh/widgets/app_button.dart';
import 'package:fithigh/widgets/app_icon.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fithigh/widgets/app_text.dart';
import 'package:fithigh/theme/colors.dart';
import 'package:fithigh/utils/images.dart';

class PersonalTab extends StatelessWidget {
  const PersonalTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
            children: [
              _ChallengeCard(
                color: AppColors.litePink,
                image: AppImage.foodIcon,
                description:
                    'Eat high protein meals to balance your diet for this week',
                createdColor: AppColors.litePink,
                endsColor: AppColors.litePink,
                createdTextColor: AppColors.red,
                endsTextColor: AppColors.red,
              ),
              _ChallengeCard(
                color: AppColors.liteYellow,
                image: AppImage.shoeIcon,
                description: 'Walk 20,000 steps today.',
                createdColor: AppColors.liteYellow,
                endsColor: AppColors.liteYellow,
                createdTextColor: AppColors.yellow,
                endsTextColor: AppColors.yellow,
              ),
              _ChallengeCard(
                color: AppColors.liteGreen,
                image: AppImage.moonIcon,
                description: 'Sleep 8 hours today',
                createdColor: AppColors.liteGreen,
                endsColor: AppColors.liteGreen,
                createdTextColor: AppColors.green,
                endsTextColor: AppColors.green,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 20.sp),
          child: AppButton(
            label: 'Create new Challenge',
            color: AppColors.grey2,
            fontWeight: 3,
            fontSize: 17.sp,
            textColor: AppColors.white,
            onPressed: () {
              context.pushNamed(
                CreatePersonalChallengePage.routeName,
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppIcon(Icons.add, size: 20.sp, color: AppColors.white),
                XMargin(10.sp),
                AppText(
                  'Create new Challenge',
                  16.sp,
                  6,
                  color: AppColors.white,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  final Color color;
  final String image;
  final String description;
  final Color createdColor;
  final Color endsColor;
  final Color createdTextColor;
  final Color endsTextColor;

  const _ChallengeCard({
    required this.color,
    required this.image,
    required this.description,
    required this.createdColor,
    required this.endsColor,
    required this.createdTextColor,
    required this.endsTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: AppColors.grey1),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Badge(
                text: 'Created',
                color: createdColor,
                textColor: createdTextColor,
              ),
              XMargin(6.sp),
              AppText('18th, may • 5:45 pm', 13.sp, 4, color: AppColors.grey3),

              const Spacer(),
              Badge(text: 'Ends', color: endsColor, textColor: endsTextColor),
              XMargin(6.sp),
              AppText('18th, may • 5:45 pm', 13.sp, 4, color: AppColors.grey3),
            ],
          ),
          YMargin(10.sp),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 48.w,
                height: 48.w,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                child: Center(
                  child: Image.asset(image, width: 28.w, height: 28.w),
                ),
              ),
              XMargin(10.w),
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: AppText(
                        description,
                        18.sp,
                        6,
                        color: AppColors.black,
                        align: TextAlign.left,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: AppColors.grey2, size: 24.sp),
            ],
          ),
        ],
      ),
    );
  }
}

class Badge extends StatelessWidget {
  final String text;
  final Color color;
  final Color textColor;
  const Badge({
    required this.text,
    required this.color,
    required this.textColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60.sp,
      padding: EdgeInsets.symmetric(vertical: 3.sp),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: AppText(text, 10.sp, 5),
    );
  }
}
