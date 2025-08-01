import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/app_text.dart';
import '../../widgets/app_button.dart';
import '../../theme/colors.dart';

class HowOftenWorkoutScreen extends StatefulWidget {
  final void Function(double) onChanged;
  const HowOftenWorkoutScreen({super.key, required this.onChanged});
  @override
  State<HowOftenWorkoutScreen> createState() => _HowOftenWorkoutScreenState();
}

class _HowOftenWorkoutScreenState extends State<HowOftenWorkoutScreen> {
  int? selectedGoal;
  final List<ActivityLevel> goals = [
    ActivityLevel(
      title: 'Little/no exercise',
      description: 'Stay home, office work, studying, driving.',
      factor: 1.2,
    ),
    ActivityLevel(
      title: 'Light exercise 1–3 days/week',
      description:
          'Walking 30 minutes, dancing, light yoga, or casual swimming once or twice a week.',
      factor: 1.375,
    ),
    ActivityLevel(
      title: 'Exercise 3–5 days/week',
      description:
          'Moderate gym sessions, jogging, or sports like soccer or basketball.',
      factor: 1.55,
    ),
    ActivityLevel(
      title: 'Intense exercise 6–7 days/week',
      description:
          'Daily gym workouts, long-distance running, HIIT, or martial arts.',
      factor: 1.725,
    ),
    ActivityLevel(
      title: 'Hard daily training',
      description:
          'Training for competition — marathon prep, two-a-day workouts, or boxing camp.',
      factor: 1.9,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            'How often do you workout per week?',
            22.sp,
            7,
            color: AppColors.buttonColor,
            align: TextAlign.left,
          ),
          YMargin(32.h),
          ...List.generate(goals.length, (index) {
            final isSelected = selectedGoal == index;
            return Padding(
              padding: EdgeInsets.only(bottom: 18.h),
              child: AppButton(
                label: goals[index].title,
                onPressed: () {
                  setState(() => selectedGoal = index);
                  widget.onChanged(goals[index].factor);
                },
                color: AppColors.white,
                borderRadius: 15.r,
                fontSize: 18.sp,
                fontWeight: 6,
                textColor: AppColors.grey3,
                height: 80.h,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                enabled: true,
                border: BorderSide(
                  color: isSelected ? Colors.orange : AppColors.grey1,
                  width: 1,
                ),
                // Custom border and icon
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            goals[index].title,
                            18.sp,
                            6,
                            color: AppColors.grey3,
                            align: TextAlign.left,
                          ),
                          YMargin(5.sp),
                          Row(
                            children: [
                              Expanded(
                                child: AppText(
                                  goals[index].description,
                                  13.sp,
                                  5,
                                  color: AppColors.grey2,
                                  align: TextAlign.left,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class ActivityLevel {
  final String title;
  final String description;
  final double factor;

  const ActivityLevel({
    required this.title,
    required this.description,
    required this.factor,
  });
}
