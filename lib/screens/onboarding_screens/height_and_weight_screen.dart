import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/app_text.dart';
import '../../widgets/scrolling_picker.dart';
import '../../theme/colors.dart';

class HeightAndWeightScreen extends StatefulWidget {
  final void Function((int height, int weight)) onChanged;

  const HeightAndWeightScreen({super.key, required this.onChanged});

  @override
  State<HeightAndWeightScreen> createState() => _HeightAndWeightScreenState();
}

class _HeightAndWeightScreenState extends State<HeightAndWeightScreen> {
  // Initial selections
  int selectedHeight = 140;
  int selectedWeight = 60;

  // Limits
  final int minHeight = 40;
  final int maxHeight = 220;

  final int minWeight = 20;
  final int maxWeight = 200;

  // Controllers
  late FixedExtentScrollController heightCtrl;
  late FixedExtentScrollController weightCtrl;

  @override
  void initState() {
    super.initState();
    heightCtrl = FixedExtentScrollController(
      initialItem: maxHeight - selectedHeight,
    ); // descending order
    weightCtrl = FixedExtentScrollController(
      initialItem: maxWeight - selectedWeight,
    ); // descending order
  }

  @override
  void dispose() {
    heightCtrl.dispose();
    weightCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          'What’s your height and weight?',
          22.sp,
          7,
          color: AppColors.buttonColor,
          align: TextAlign.left,
        ),
        YMargin(100.sp),

        Row(
          children: [
            _pickerColumn(
              label: 'Height',
              controller: heightCtrl,
              min: minHeight,
              max: maxHeight,
              selected: selectedHeight,
              unit: 'cm',
              onChanged: (val) {
                setState(() => selectedHeight = val);
                widget.onChanged((selectedHeight, selectedWeight));
              },
            ),

            _pickerColumn(
              label: 'Weight',
              controller: weightCtrl,
              min: minWeight,
              max: maxWeight,
              selected: selectedWeight,
              unit: 'kg',
              onChanged: (val) {
                setState(() => selectedWeight = val);
                widget.onChanged((selectedHeight, selectedWeight));
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _pickerColumn({
    required String label,
    required FixedExtentScrollController controller,
    required int min,
    required int max,
    required int selected,
    required ValueChanged<int> onChanged,
    String? unit,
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
            unit: unit,
            isAscending: false,
            onChanged: onChanged,
            controller: controller,
          ),
        ],
      ),
    );
  }
}
