import 'dart:io';
import 'package:fithigh/utils/extensions.dart';
import 'package:fithigh/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fithigh/widgets/app_text.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:fithigh/theme/colors.dart';
import 'package:timeago/timeago.dart' as timeago;

enum ImageType { memory, assets }

class ViewChallengeGroupArgument {
  final String imagePath;
  final String unit;
  final String quantity;
  final String description;
  final DateTime createdDate;
  final DateTime endDate;
  final List<String> invitedMembers;
  final ImageType imageType;
  ViewChallengeGroupArgument({
    required this.imagePath,
    required this.unit,
    required this.quantity,
    required this.description,
    required this.createdDate,
    required this.endDate,
    required this.invitedMembers,
    required this.imageType,
  });
}

class ViewChallengeGroupPage extends StatelessWidget {
  static const String routeName = "/viewChallengeGroupPage";
  final ViewChallengeGroupArgument args;
  const ViewChallengeGroupPage({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    final createdTime = timeago.format(args.createdDate, allowFromNow: true);
    final endTime = timeago.format(args.endDate, allowFromNow: true);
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
                  child: Container(
                    width: 110.sp,
                    height: 110.sp,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.grey1,
                    ),
                    child: ClipOval(
                      child:
                          args.imageType == ImageType.memory
                              ? Image.file(
                                File(args.imagePath),
                                width: 110.sp,
                                height: 110.sp,
                                fit: BoxFit.cover,
                              )
                              : Image.asset(
                                args.imagePath,
                                width: 110.sp,
                                height: 110.sp,
                                fit: BoxFit.cover,
                              ),
                    ),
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
                            'Created on   ',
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
                            'Ends on   ',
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
                YMargin(18.h),
                Align(
                  alignment: Alignment.centerLeft,
                  child: AppText(
                    'Invite via email',
                    15.sp,
                    6,
                    color: AppColors.black,
                    align: TextAlign.left,
                  ),
                ),

                YMargin(5.h),

                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 48.h,
                        padding: EdgeInsets.symmetric(horizontal: 14.w),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(color: AppColors.grey1),
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Enter E-mail address',
                            hintStyle: TextStyle(
                              fontSize: 15.sp,
                              color: AppColors.grey2,
                            ),
                          ),
                          style: TextStyle(fontSize: 15.sp),
                        ),
                      ),
                    ),
                    XMargin(8.w),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.black,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: IconButton(
                        icon: Icon(
                          Icons.send,
                          color: AppColors.white,
                          size: 22.sp,
                        ),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
                YMargin(15.h),

                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    vertical: 12.h,
                    horizontal: 16.w,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.grey1),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          AppText("Copy link to share to friends", 13.sp, 6),
                        ],
                      ),
                      YMargin(5.sp),
                      Row(
                        children: [
                          Expanded(
                            child: AppText(
                              'https://fithigh.com/join/abc123',
                              14.sp,
                              5,
                              color: AppColors.grey3,
                              align: TextAlign.left,
                              textOverflow: TextOverflow.ellipsis,
                            ),
                          ),
                          XMargin(10.w),
                          GestureDetector(
                            onTap: () {
                              // Copy to clipboard logic here
                            },
                            child: Row(
                              children: [
                                Icon(
                                  Icons.copy,
                                  color: AppColors.black,
                                  size: 20.sp,
                                ),
                                XMargin(4.w),
                                AppText(
                                  'Copy link',
                                  14.sp,
                                  5,
                                  color: AppColors.black,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                YMargin(24.h),
                Align(
                  alignment: Alignment.centerLeft,
                  child: AppText(
                    'Invited members',
                    15.sp,
                    6,
                    color: AppColors.black,
                    align: TextAlign.left,
                  ),
                ),
                YMargin(8.h),
                if (!args.invitedMembers.isNotEmpty)
                  Column(
                    children: [
                      Image.asset(AppImage.emailIcon, height: 90.sp),
                      YMargin(10.sp),
                      AppText(
                        "You haven't invited anybody to this group yet",
                        13.sp,
                        5,
                      ),
                    ],
                  ),
                ...args.invitedMembers.asMap().entries.map((entry) {
                  final idx = entry.key + 1;
                  final email = entry.value;
                  return Padding(
                    padding: EdgeInsets.only(bottom: 8.h),
                    child: Row(
                      children: [
                        AppText('$idx', 15.sp, 5, color: AppColors.black),
                        XMargin(8.w),
                        Expanded(
                          child: AppText(
                            email,
                            15.sp,
                            5,
                            color: AppColors.black,
                            align: TextAlign.left,
                          ),
                        ),
                        XMargin(8.w),
                        GestureDetector(
                          onTap: () {},
                          child: AppText(
                            'Revoke',
                            15.sp,
                            5,
                            color: AppColors.red,
                          ),
                        ),
                        XMargin(12.w),
                        GestureDetector(
                          onTap: () {},
                          child: AppText(
                            'Remind',
                            15.sp,
                            5,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                YMargin(18.h),
                Align(
                  alignment: Alignment.centerLeft,
                  child: AppText(
                    'Members',
                    15.sp,
                    6,
                    color: AppColors.black,
                    align: TextAlign.left,
                  ),
                ),
                YMargin(8.h),
                if (![].isNotEmpty)
                  Column(
                    children: [
                      Image.asset(AppImage.membersIcon, height: 90.sp),
                      YMargin(10.sp),
                      AppText("Noboady has joined this group yet!", 13.sp, 5),
                    ],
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
