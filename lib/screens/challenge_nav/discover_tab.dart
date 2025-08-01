import 'package:fithigh/screens/challenge_nav/create_group_challenge.dart';
import 'package:fithigh/screens/challenge_nav/view_challenge_group.dart';
import 'package:fithigh/utils/extensions.dart';
import 'package:fithigh/widgets/app_button.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fithigh/widgets/app_text.dart';
import 'package:fithigh/theme/colors.dart';
import 'package:fithigh/utils/images.dart';

class DiscoverTab extends StatelessWidget {
  const DiscoverTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_DiscoverCard> challenges = [
      _DiscoverCard(
        image: AppImage.d1,
        endDate: DateTime.now().add(Duration(hours: 15)),
        quantity: 20,
        startDate: DateTime.now(),
        unit: "Kcal",
        color: const Color(0xFF3B5B1B),
      ),
      _DiscoverCard(
        image: AppImage.d2,
        endDate: DateTime.now().add(Duration(hours: 25)),
        quantity: 15,
        startDate: DateTime.now(),
        unit: "steps",
        color: const Color(0xFF4AC7C7),
      ),
      _DiscoverCard(
        image: AppImage.d3,
        endDate: DateTime.now().add(Duration(hours: 5)),
        quantity: 15,
        startDate: DateTime.now(),
        unit: "steps",
        color: const Color(0xFF3B5BDB),
      ),
      _DiscoverCard(
        image: AppImage.d4,
        endDate: DateTime.now().add(Duration(hours: 10)),
        quantity: 3450,
        startDate: DateTime.now(),
        unit: "kg protein",
        color: const Color(0xFF3B3B3B),
      ),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      'HEALTHY COMPETITIONS',
                      12.sp,
                      5,
                      color: AppColors.grey3,
                      align: TextAlign.left,
                    ),
                    AppButton(
                      label: "Create group",
                      fontWeight: 5,
                      fontSize: 13.sp,
                      width: 0.4.sw,
                      height: 30.sp,
                      onPressed: () {
                        context.pushNamed(
                          CreateGroupChallengePage.routeName,
                        );
                      },
                    ),
                  ],
                ),
                AppText(
                  'Join group challenges that share the same journey with you',
                  18.sp,
                  7,
                  color: AppColors.black,
                  align: TextAlign.left,
                ),
                YMargin(10.h),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 8.w,
            ).add(EdgeInsets.only(top: 35.sp)),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: challenges.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 60.h,
                crossAxisSpacing: 12.w,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                final c = challenges[index];
                return _DiscoverCard(
                  image: c.image,
                  color: c.color,
                  endDate: c.endDate,
                  quantity: c.quantity,
                  startDate: c.startDate,
                  unit: c.unit,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _DiscoverCard extends StatelessWidget {
  final String image;
  final Color color;
  final String unit;
  final DateTime startDate, endDate;
  final int quantity;

  const _DiscoverCard({
    required this.image,
    required this.color,
    required this.endDate,
    required this.quantity,
    required this.startDate,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              top: 55.w,
              left: 13.w,
              right: 13.w,
              bottom: 13.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                YMargin(20.sp),
                AppText(
                  "Take $quantity kcal in ${endDate.difference(startDate).inHours} hours",
                  20.sp,
                  8,
                  color: AppColors.white,
                  align: TextAlign.left,
                  maxLines: 2,
                ),
                YMargin(5.sp),
                AppText(
                  "78 people on this challenge already",
                  13.sp,
                  5,
                  color: AppColors.white,
                  align: TextAlign.left,
                  maxLines: 2,
                ),
                YMargin(5.sp),
                AppButton(
                  label: "Join",
                  fontWeight: 5,
                  color: AppColors.grey2,
                  textColor: AppColors.white,
                  height: 40.sp,
                  onPressed: () {
                    context.pushNamed(
                      ViewChallengeGroupPage.routeName,
                      arguments: ViewChallengeGroupArgument(
                        imagePath: image,
                        imageType: ImageType.assets,
                        unit: unit,
                        description:
                            "Take $quantity kcal in ${endDate.difference(startDate).inHours} hours",
                        createdDate: startDate,
                        quantity: quantity.toString(),
                        endDate: endDate,
                        
                        invitedMembers: [],
                      ),
                    );
                  },
                ),
                // Center(
                //   child: Container(
                //     width: double.infinity,
                //     height: 38.h,
                //     margin: EdgeInsets.only(top: 8.h),
                //     decoration: BoxDecoration(
                //       color: const Color(0xFF8B8175),
                //       borderRadius: BorderRadius.circular(16.r),
                //     ),
                //     child: Center(
                //       child: AppText('Join', 16.sp, 6, color: Colors.white),
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ),
        Positioned(
          top: -38.w,
          left: 0,
          right: 0,
          child: Center(
            child: CircleAvatar(
              backgroundColor: AppColors.white,
              radius: 50.sp,
              backgroundImage: AssetImage(image),
            ),
          ),
        ),
      ],
    );
  }
}
