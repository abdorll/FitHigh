import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/app_text.dart';
import '../../widgets/scrolling_picker.dart'; // <-- Make sure this path is correct
import '../../theme/colors.dart';

class AgeScreen extends StatefulWidget {
  final void Function(String) onChanged;

  const AgeScreen({super.key, required this.onChanged});

  @override
  State<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> {
  final DateTime now = DateTime.now();

  static const int earliestYear = 1900;

  late int selectedDay = now.day;
  late int selectedMonth = now.month;
  late int selectedYear = now.year - 3;

  int get maxDayForCurrentSelection =>
      (selectedYear == now.year && selectedMonth == now.month)
          ? now.day
          : DateTime(selectedYear, selectedMonth + 1, 0).day;

  int get maxMonthForCurrentYear => (selectedYear == now.year) ? now.month : 12;

  late FixedExtentScrollController dayCtrl;
  late FixedExtentScrollController monthCtrl;
  late FixedExtentScrollController yearCtrl;

  @override
  void initState() {
    super.initState();
    dayCtrl = FixedExtentScrollController(
      initialItem: maxDayForCurrentSelection - selectedDay,
    ); // descending
    monthCtrl = FixedExtentScrollController(
      initialItem: maxMonthForCurrentYear - selectedMonth,
    ); // descending

    yearCtrl = FixedExtentScrollController(
      initialItem: now.year - selectedYear,
    ); // descending
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          'What’s your age ?',
          22.sp,
          7,
          color: AppColors.buttonColor,
          align: TextAlign.left,
        ),
        YMargin(100.sp),

        Row(
          children: [
            // ---------- DAY ----------
            _pickerColumn(
              label: 'Day',
              controller: dayCtrl,
              min: 1,
              max: maxDayForCurrentSelection,
              selected: selectedDay,
              onChanged: (val) {
                setState(() => selectedDay = val);
                widget.onChanged(
                  DateTime(selectedYear, selectedMonth, selectedDay).toIso8601String(),
                );
              },
            ),

            // ---------- MONTH ----------
            _pickerColumn(
              label: 'Month',
              controller: monthCtrl,
              min: 1,
              max: maxMonthForCurrentYear,
              selected: selectedMonth,
              onChanged: (val) {
                setState(() {
                  selectedMonth = val;
                  widget.onChanged(
                    DateTime(
                      selectedYear,
                      selectedMonth,
                      selectedDay,
                    ).toIso8601String(),
                  );
                  // update day range if month shrinked
                  final newMaxDay = maxDayForCurrentSelection;
                  if (selectedDay > newMaxDay) selectedDay = newMaxDay;
                  dayCtrl.jumpToItem(newMaxDay - selectedDay);
                });
              },
            ),

            // ---------- YEAR ----------
            _pickerColumn(
              label: 'Year',
              controller: yearCtrl,
              min: earliestYear,
              max: now.year,
              selected: selectedYear,
              onChanged: (val) {
                setState(() {
                  selectedYear = val;
                  widget.onChanged(
                    DateTime(
                      selectedYear,
                      selectedMonth,
                      selectedDay,
                    ).toIso8601String(),
                  );
                  // update month and day ranges if year = current
                  final newMaxMonth = maxMonthForCurrentYear;
                  if (selectedMonth > newMaxMonth) {
                    selectedMonth = newMaxMonth;
                    monthCtrl.jumpToItem(newMaxMonth - selectedMonth);
                  }
                  final newMaxDay = maxDayForCurrentSelection;
                  if (selectedDay > newMaxDay) {
                    selectedDay = newMaxDay;
                    dayCtrl.jumpToItem(newMaxDay - selectedDay);
                  }
                });
              },
            ),
          ],
        ),
      ],
    );
  }

  // ---------- little helper to avoid repetition ----------
  Widget _pickerColumn({
    required String label,
    required FixedExtentScrollController controller,
    required int min,
    required int max,
    required int selected,
    required ValueChanged<int> onChanged,
  }) {
    return Expanded(
      child: Column(
        children: [
          AppText(label, 16.sp, 6),
          YMargin(12.sp),
          ScrollingPicker(
            selectedValue: selected,
            minValue: min,
            maxValue: max,
            isAscending: false,
            onChanged: onChanged,
            controller: controller,
          ),
        ],
      ),
    );
  }
}
