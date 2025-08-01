import 'package:fithigh/theme/colors.dart';
import 'package:fithigh/widgets/app_button.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:fithigh/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GenderScreen extends StatefulWidget {
  static const String routeName = '/genderScreen';
  GenderScreen({required this.onChanged, super.key});
  void Function(String) onChanged;
  @override
  _GenderScreenState createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
  String? selectedGender;
  final List<String> genders = ['Male', 'Female'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            'What’s your gender ?',
            22.sp,
            7,
            color: AppColors.buttonColor,
            align: TextAlign.left,
          ),
          YMargin(24),
          ...List.generate(genders.length, (index) {
            final isSelected = selectedGender == genders[index];
            return Padding(
              padding: EdgeInsets.only(bottom: 18.h),
              child: AppButton(
                label: genders[index],
                onPressed: () {
                  setState(() => selectedGender = genders[index]);
                  widget.onChanged(selectedGender!);
                },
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
              ),
            );
          }),
        ],
      ),
    );
  }
}
