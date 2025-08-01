import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/colors.dart';
import 'app_text.dart';

class ScrollingPicker extends StatelessWidget {
  final int selectedValue;
  final int minValue;
  final int maxValue;
  final int? dividend;
  final String? unit;
  final bool? isAscending;
  final ValueChanged<int> onChanged;
  final bool isHorizontal;
  final FixedExtentScrollController? controller; // <-- Add this

  const ScrollingPicker({
    super.key,
    required this.selectedValue,
    required this.minValue,
    required this.maxValue,
    required this.onChanged,
    this.unit,
    this.dividend,
    this.isHorizontal = false,
    this.isAscending = true,
    this.controller, // <-- Add this
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: isHorizontal ? 100.h : 0.3.sh,
      child: isHorizontal ? _buildHorizontalPicker() : _buildVerticalPicker(),
    );
  }

  Widget _buildVerticalPicker() {
    final itemExtent = 34.h;
    final itemCount = maxValue - minValue + 1;

    final initialItem =
        isAscending! ? selectedValue - minValue : maxValue - selectedValue;

    final scrollController = FixedExtentScrollController(
      initialItem: initialItem,
    );

    return ListWheelScrollView.useDelegate(
      controller: scrollController,
      itemExtent: itemExtent,
      diameterRatio: 2.5,
      magnification: 1.3,
      useMagnifier: true,
      physics: const FixedExtentScrollPhysics(),
      onSelectedItemChanged: (index) {
        final value = isAscending! ? minValue + index : maxValue - index;
        onChanged(value);
      },
      childDelegate: ListWheelChildBuilderDelegate(
        childCount: itemCount,
        builder: (context, index) {
          final value = isAscending! ? minValue + index : maxValue - index;

          final isSelected = value == selectedValue;

          return GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              scrollController.animateToItem(
                index,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
              onChanged(value);
            },
            child: Center(
              child: Container(
                decoration:
                    isSelected
                        ? BoxDecoration(
                          color: AppColors.inputFill,
                          borderRadius: BorderRadius.circular(60.r),
                        )
                        : null,
                padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 4.h),
                child: AppText(
                  '${dividend == null ? value : (value / (dividend ?? 1))}${unit != null ? " $unit" : ""}',
                  20.sp,
                  isSelected ? 8 : 5,
                  color: isSelected ? AppColors.buttonColor : AppColors.grey1,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHorizontalPicker() {
    // final controller = FixedExtentScrollController(
    //   initialItem: selectedValue - minValue,
    // );

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: maxValue - minValue + 1,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      itemBuilder: (context, index) {
        final value = minValue + index;
        final isSelected = value == selectedValue;
        return GestureDetector(
          onTap: () => onChanged(value),
          child: Center(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 8.w),
              decoration:
                  isSelected
                      ? BoxDecoration(
                        color: AppColors.inputFill,
                        borderRadius: BorderRadius.circular(60.r),
                      )
                      : null,
              padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 4.h),
              child: AppText(
                '${dividend == null ? value : (value / (dividend ?? 1))}${unit != null ? " $unit" : ""}',
                20.sp,
                isSelected ? 8 : 5,
                color: isSelected ? AppColors.buttonColor : AppColors.grey1,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPickerItem(BuildContext context, int index) {
    final value = switch (isAscending) {
      true => minValue + index,
      _ => maxValue - index,
    };
    final isSelected = value == selectedValue;
    return Center(
      child: Container(
        decoration:
            isSelected
                ? BoxDecoration(
                  color: AppColors.inputFill,
                  borderRadius: BorderRadius.circular(60.r),
                )
                : null,
        padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 4.h),
        child: AppText(
          '${dividend == null ? value : (value / (dividend ?? 1))}${unit != null ? " $unit" : ""}',
          20.sp,
          isSelected ? 8 : 5,
          color: isSelected ? AppColors.buttonColor : AppColors.grey1,
        ),
      ),
    );
  }
}
