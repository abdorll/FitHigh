import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/app_text.dart';
import '../../widgets/scrolling_picker.dart'; // <-- Make sure this path is correct
import '../../theme/colors.dart';

class WeightLossScreen extends StatefulWidget {
  final void Function(int) onChanged;

  const WeightLossScreen({super.key, required this.onChanged});

  @override
  State<WeightLossScreen> createState() => _WeightLossScreenState();
}

class _WeightLossScreenState extends State<WeightLossScreen> {
  int selectedWeight = 25;
  final int minWeight = 25;
  final int maxWeight = 200;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          'How much of your weight do you want to lose?',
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
            AppText("$selectedWeight kg", 40.sp, 7, color: AppColors.orange),
            XMargin(7.sp),
            AppText("of your weight", 20.sp, 5),
          ],
        ),

        ScrollingPicker(
          selectedValue: selectedWeight,
          minValue: minWeight,
          unit: "kg",
          maxValue: maxWeight,
          isHorizontal: true,
          onChanged: (newWeight) {
            setState(() {
              selectedWeight = newWeight;
            });
            widget.onChanged(selectedWeight);
          },
        ),
      ],
    );
  }
}
