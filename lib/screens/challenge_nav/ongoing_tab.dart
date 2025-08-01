import 'package:fithigh/widgets/app_icon.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fithigh/widgets/app_text.dart';
import 'package:fithigh/theme/colors.dart';
import 'package:fithigh/utils/images.dart';
import 'package:fithigh/screens/challenge_nav/personal_tab.dart' as bg;

class OngoingTab extends StatelessWidget {
  const OngoingTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_OngoingChallenge> challenges = [
      _OngoingChallenge(
        image: AppImage.d1,
        color: const Color(0xFF3B5B1B),
        title: 'Take 3,450 kcal in 30 hours',
        creator: 'Majek fashek',
        creatorImage: AppImage.d1,
        participants: 78,
        timeLeft: '3 hours remaining',
      ),
      _OngoingChallenge(
        image: AppImage.d2,
        color: const Color(0xFF9B1B6B),
        title: 'Take 500 grams of vitamin daily',
        creator: 'You',
        creatorImage: AppImage.d2,
        participants: 3,
        timeLeft: '3 hours remaining',
      ),
      _OngoingChallenge(
        image: AppImage.d3,
        color: const Color(0xFF4AC7C7),
        title: 'Take 3,450 steps in 10 hours',
        creator: 'Majek fashek',
        creatorImage: AppImage.d3,
        participants: 78,
        timeLeft: '3 hours remaining',
      ),
      _OngoingChallenge(
        image: AppImage.d5,
        color: const Color(0xFF3B5BDB),
        title: 'Maintain 62kg for a month',
        creator: 'Majek fashek',
        creatorImage: AppImage.d5,
        participants: 78,
        timeLeft: '3 hours remaining',
      ),
      _OngoingChallenge(
        image: AppImage.d6,
        color: const Color(0xFF7B4B4B),
        title: 'Take 10 liters of water daily',
        creator: 'You',
        creatorImage: AppImage.d6,
        participants: 10,
        timeLeft: '3 hours remaining',
      ),
      _OngoingChallenge(
        image: AppImage.d4,
        color: const Color(0xFF3B3B3B),
        title: 'Take 10 liters of water daily',
        creator: 'You',
        creatorImage: AppImage.d4,
        participants: 10,
        timeLeft: '3 hours remaining',
      ),
    ];

    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 10.w),
      itemCount: challenges.length,
      separatorBuilder: (_, __) => YMargin(18.h),
      itemBuilder: (context, index) {
        final c = challenges[index];
        return _OngoingCard(
          image: c.image,
          color: c.color,
          title: c.title,
          creator: c.creator,
          creatorImage: c.creatorImage,
          participants: c.participants,
          timeLeft: c.timeLeft,
        );
      },
    );
  }
}

class _OngoingChallenge {
  final String image;
  final Color color;
  final String title;
  final String creator;
  final String creatorImage;
  final int participants;
  final String timeLeft;
  _OngoingChallenge({
    required this.image,
    required this.color,
    required this.title,
    required this.creator,
    required this.creatorImage,
    required this.participants,
    required this.timeLeft,
  });
}

class _OngoingCard extends StatelessWidget {
  final String image;
  final Color color;
  final String title;
  final String creator;
  final String creatorImage;
  final int participants;
  final String timeLeft;
  const _OngoingCard({
    required this.image,
    required this.color,
    required this.title,
    required this.creator,
    required this.creatorImage,
    required this.participants,
    required this.timeLeft,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(22.r),
      ),
      padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 18.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              bg.Badge(
                text: 'Created',
                color: AppColors.white,
                textColor: color,
              ),
              XMargin(6.w),
              AppText('18th, may • 5:45 pm', 13.sp, 4, color: AppColors.white),
              XMargin(10.w),
              bg.Badge(text: 'Ends', color: AppColors.white, textColor: color),
              XMargin(6.w),
              AppText('18th, may • 5:45 pm', 13.sp, 4, color: AppColors.white),
            ],
          ),
          YMargin(12.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100.r),
                child: Image.asset(
                  image,
                  width: 44.w,
                  height: 44.w,
                  fit: BoxFit.cover,
                ),
              ),
              XMargin(12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      title,
                      18.sp,
                      8,
                      color: AppColors.white,
                      align: TextAlign.left,
                      maxLines: 2,
                    ),
                    YMargin(8.h),
                    Row(
                      children: [
                        AppIcon(
                          Icons.groups_outlined,
                          color: AppColors.white,
                          size: 18.sp,
                        ),
                        XMargin(4.w),
                        AppText(
                          '$participants participants',
                          13.sp,
                          5,
                          color: AppColors.white,
                        ),
                        XMargin(16.w),
                        Icon(
                          Icons.access_time,
                          color: AppColors.white,
                          size: 18.sp,
                        ),
                        XMargin(4.w),
                        AppText(timeLeft, 13.sp, 5, color: AppColors.white),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          YMargin(12.h),
          Divider(
            color: AppColors.white.withOpacity(0.3),
            thickness: 1,
            height: 1,
          ),
          YMargin(10.h),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100.r),
                child: Image.asset(
                  creatorImage,
                  width: 28.w,
                  height: 28.w,
                  fit: BoxFit.cover,
                ),
              ),
              XMargin(10.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(creator, 13.sp, 6, color: AppColors.white),
                  AppText(
                    'Challenge Creator',
                    11.sp,
                    4,
                    color: AppColors.white,
                  ),
                ],
              ),
              const Spacer(),
              Icon(Icons.chevron_right, color: AppColors.white, size: 28.sp),
            ],
          ),
        ],
      ),
    );
  }
}
