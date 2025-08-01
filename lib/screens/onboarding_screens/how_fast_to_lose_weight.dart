import 'package:fithigh/widgets/app_button.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/app_text.dart';
import '../../widgets/scrolling_picker.dart'; // <-- Make sure this path is correct
import '../../theme/colors.dart';

class HowFastToLoseWeightScreen extends StatefulWidget {
  final void Function(int) onChanged;

  const HowFastToLoseWeightScreen({super.key, required this.onChanged});

  @override
  State<HowFastToLoseWeightScreen> createState() => _WeightScreenState();
}

class _WeightScreenState extends State<HowFastToLoseWeightScreen> {
  int selected = 1;
  final int min = 1;
  final int max = 12;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          'How fast do you want to reach your goal?',
          22.sp,
          7,
          color: AppColors.buttonColor,
          align: TextAlign.left,
        ),
        YMargin(100.sp),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppText("Lose", 20.sp, 5),
            XMargin(7.sp),
            AppText("${selected / 10} kg", 40.sp, 7, color: AppColors.orange),
            XMargin(7.sp),
            AppText("per week", 20.sp, 5),
          ],
        ),

        ScrollingPicker(
          selectedValue: selected,
          minValue: min,
          unit: "kg",
          maxValue: max,
          isHorizontal: true,
          dividend: 10,
          onChanged: (newWeight) {
            setState(() {
              selected = newWeight;
            });
            widget.onChanged(selected);
          },
        ),

        YMargin(20.sp),
        if (selected != 8)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.sp),
            child: AppButton(
              label: 'Recommended',
              color: Colors.grey.shade100,
              fontWeight: 3,
              fontSize: 17.sp,
              textColor: AppColors.black,
              onPressed: () {
                setState(() {
                  selected = 8;
                });
              },
            ),
          ),
      ],
    );
  }
}
