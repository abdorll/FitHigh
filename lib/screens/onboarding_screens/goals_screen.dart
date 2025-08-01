import 'package:fithigh/utils/images.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/app_text.dart';
import '../../widgets/app_button.dart';
import '../../theme/colors.dart';

class GoalsScreen extends StatefulWidget {
  static const String routeName = "/goalsScreen";
  const GoalsScreen({super.key});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  int? selectedGoal;
  final List<String> goals = [
    'Lose weight',
    'Reduce stress',
    'Get Fit',
    'Improve immunity',
    'Boost Energy',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            'What are your top health goals for this year?',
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
                label: goals[index],
                onPressed: () => setState(() => selectedGoal = index),
                color: AppColors.white,
                borderRadius: 40.r,
                fontSize: 18.sp,
                fontWeight: 6,
                textColor: AppColors.grey3,
                height: 60.h,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                enabled: true,
                border: BorderSide(
                  color: isSelected ? Colors.orange : AppColors.grey1,
                  width: 1,
                ),
                // Custom border and icon
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Row(
                        children: [
                          Image.asset(
                            AppImage.checkedIcon,
                            color: isSelected ? AppColors.orange : null,
                            height: 25.sp,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 7,
                      child: AppText(
                        goals[index],
                        18.sp,
                        6,
                        color: AppColors.grey2,
                        align: TextAlign.left,
                      ),
                    ),
                    Expanded(flex: 1, child: SizedBox.shrink()),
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
