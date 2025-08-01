import 'package:fithigh/utils/extensions.dart';
import 'package:fithigh/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fithigh/widgets/app_text.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:fithigh/theme/colors.dart';
import 'package:timeago/timeago.dart' as timeago;

class ViewPersonalChallengeArgument {
  final String unit;
  final String quantity;
  final String description;
  final String avatarIcon;
  final DateTime createdDate;
  final DateTime endDate;
  final Color avatarColor;
  final String type;

  ViewPersonalChallengeArgument({
    required this.unit,
    required this.quantity,
    required this.description,
    required this.createdDate,
    required this.endDate,
    required this.avatarIcon,
    required this.avatarColor,
    required this.type,
  });
}

class ViewPersonalChallengePage extends StatelessWidget {
  static const String routeName = "/viewPersonalChallengePage";
  final ViewPersonalChallengeArgument args;
  const ViewPersonalChallengePage({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    final createdTime = timeago.format(args.createdDate, allowFromNow: true);
    final endTime = timeago.format(args.endDate, allowFromNow: true);

    String avatarIcon() => switch (args.type) {
      'Born calorie' => AppImage.foodIcon,
      'Drink water' => AppImage.waterIcon,
      'Gain carbohydrate' => AppImage.calorieIcon,
      'Gain protein' => AppImage.proteinIcon,
      'Take steps' => AppImage.shoeIcon,
      _ => "",
    };
    Color avatarColor() => switch (args.type) {
      'Born calorie' => AppColors.liteGreen,
      'Drink water' => Color.lerp(AppColors.blue, AppColors.white, 0.8)!,
      'Gain carbohydrate' => AppColors.litePink,
      'Gain protein' => Color.lerp(Colors.purple, AppColors.white, 0.8)!,
      'Take steps' => AppColors.liteYellow,
      _ => Colors.white,
    };

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                YMargin(18.h),
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () => context.pop(),
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      size: 22.sp,
                      color: AppColors.black,
                    ),
                  ),
                ),
                YMargin(10.h),
                Center(
                  child: CircleAvatar(
                    backgroundColor: avatarColor(),
                    radius: 60.sp,
                    child: Image.asset(avatarIcon(), height: 50.sp),
                  ),
                ),
                YMargin(18.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText(
                      'Climb the leaderboard to the top to win a trophy',
                      16.sp,
                      5,
                      color: AppColors.black,
                    ),
                    XMargin(8.w),
                    const Text('🏆', style: TextStyle(fontSize: 22)),
                  ],
                ),
                YMargin(18.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(18.r),
                    border: Border.all(color: AppColors.grey1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppText(
                            'Description',
                            16.sp,
                            7,
                            color: AppColors.black,
                          ),
                          const Spacer(),
                          Icon(Icons.edit, color: AppColors.green, size: 22.sp),
                          XMargin(12.w),
                          Icon(
                            Icons.delete_outline,
                            color: AppColors.red,
                            size: 22.sp,
                          ),
                        ],
                      ),
                      YMargin(10.h),
                      AppText(
                        args.description,
                        15.sp,
                        5,
                        color: AppColors.black,
                        align: TextAlign.left,
                      ),
                      YMargin(8.h),
                      AppText(
                        '0 ${args.unit} taken',
                        14.sp,
                        4,
                        color: AppColors.grey3,
                      ),
                      YMargin(2.h),
                      AppText('Public group', 14.sp, 4, color: AppColors.grey3),
                      YMargin(2.h),
                      AppText(
                        '10 ${args.unit} remaining',
                        14.sp,
                        4,
                        color: AppColors.grey3,
                      ),
                      YMargin(8.h),
                      Row(
                        children: [
                          AppText(
                            'Created on  ',
                            13.sp,
                            4,
                            color: AppColors.grey3,
                          ),
                          AppText(
                            _formatDate(args.createdDate),
                            13.sp,
                            4,
                            color: AppColors.grey3,
                          ),
                          const Spacer(),
                          AppText(
                            _formatTime(args.createdDate),
                            13.sp,
                            4,
                            color: AppColors.grey3,
                          ),
                        ],
                      ),
                      YMargin(2.h),
                      Row(
                        children: [
                          AppText(
                            'Ends on  ',
                            13.sp,
                            4,
                            color: AppColors.grey3,
                          ),
                          AppText(
                            _formatDate(args.endDate),
                            13.sp,
                            4,
                            color: AppColors.grey3,
                          ),
                          const Spacer(),
                          AppText(
                            _formatTime(args.endDate),
                            13.sp,
                            4,
                            color: AppColors.grey3,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                YMargin(30.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    // Example: Thursday, 18th May 2025
    final months = [
      '',
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final day = date.day;
    final month = months[date.month];
    final year = date.year;
    final weekday = _weekdayName(date.weekday);
    return '$weekday, ${_ordinal(day)} $month $year';
  }

  String _formatTime(DateTime date) {
    // Example: 5:45 pm
    final hour = date.hour;
    final minute = date.minute.toString().padLeft(2, '0');
    final suffix = hour >= 12 ? 'pm' : 'am';
    final hour12 = hour > 12 ? hour - 12 : hour;
    return '$hour12:$minute $suffix';
  }

  String _ordinal(int number) {
    if (number >= 11 && number <= 13) {
      return '${number}th';
    }
    switch (number % 10) {
      case 1:
        return '${number}st';
      case 2:
        return '${number}nd';
      case 3:
        return '${number}rd';
      default:
        return '${number}th';
    }
  }

  String _weekdayName(int weekday) {
    switch (weekday) {
      case 1:
        return 'Monday';
      case 2:
        return 'Tuesday';
      case 3:
        return 'Wednesday';
      case 4:
        return 'Thursday';
      case 5:
        return 'Friday';
      case 6:
        return 'Saturday';
      case 7:
        return 'Sunday';
      default:
        return '';
    }
  }
}
