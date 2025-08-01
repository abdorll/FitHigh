import 'dart:io';
import 'package:fithigh/screens/challenge_nav/view_challenge_group.dart';
import 'package:fithigh/utils/extensions.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fithigh/widgets/app_text.dart';
import 'package:fithigh/widgets/app_input_field.dart';
import 'package:fithigh/widgets/app_button.dart';
import 'package:fithigh/theme/colors.dart';
import 'package:image_picker/image_picker.dart';

class CreateGroupChallengePage extends StatefulWidget {
  static const String routeName = "/createGroupChallengePage";
  const CreateGroupChallengePage({super.key});

  @override
  State<CreateGroupChallengePage> createState() =>
      _CreateGroupChallengePageState();
}

class _CreateGroupChallengePageState extends State<CreateGroupChallengePage> {
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();

  final List<String> _challengeOptions = [
    'Born calorie',
    'Drink water',
    'Gain carbohydrate',
    'Gain protein',
    'Take steps',
  ];

  final Map<String, String> _challengeUnit = {
    'Born calorie': 'Cal',
    'Drink water': 'Litre',
    'Gain carbohydrate': 'Kg',
    'Gain protein': 'Kg',
    'Take steps': 'Steps',
  };

  String? _selectedChallenge;
  String? _selectedUnit;
  DateTime? _startDate;
  DateTime? _endDate;
  bool isInvalidDate = false;
  Color? _selectedColor;
  String _groupType = 'Private';
  File? _selectedImage;

  final List<Color> _themeColors = [
    const Color(0xFF1DE9B6),
    const Color(0xFF00B8D4),
    const Color(0xFF263238),
    const Color(0xFF607D8B),
    const Color(0xFFF8BBD0),
    const Color(0xFF1976D2),
    const Color(0xFFB71C1C),
    const Color(0xFF388E3C),
    const Color(0xFFFFEB3B),
    const Color(0xFFFF9800),
    const Color(0xFF6D4C41),
    const Color(0xFFD32F2F),
  ];

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _startDate = picked;
        _validateDates();
      });
    }
  }

  Future<void> _pickEndDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _endDate ?? (_startDate ?? DateTime.now()),
      firstDate: _startDate ?? DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _endDate = picked;
        _validateDates();
      });
    }
  }

  void _validateDates() {
    if (_startDate != null && _endDate != null) {
      isInvalidDate = !_startDate!.isBefore(_endDate!);
    } else {
      isInvalidDate = false;
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w),
            child: Column(
              children: [
                YMargin(10.h),
                GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    width: 120.sp,
                    height: 120.sp,
                    decoration: BoxDecoration(
                      color: AppColors.grey1,
                      shape: BoxShape.circle,
                    ),
                    child:
                        _selectedImage == null
                            ? Icon(
                              Icons.add_photo_alternate_outlined,
                              size: 60,
                              color: Colors.black45,
                            )
                            : ClipOval(
                              child: Image.file(
                                _selectedImage!,
                                width: 120.sp,
                                height: 120.sp,
                                fit: BoxFit.cover,
                              ),
                            ),
                  ),
                ),
                YMargin(18.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText(
                      'Climb the leaderboard to the top to win a trophy',
                      16.sp,
                      5,
                      color: AppColors.black,
                    ),
                    XMargin(8.w),
                    const Text('🏆', style: TextStyle(fontSize: 22)),
                  ],
                ),
                YMargin(18.h),
                AppInputField(
                  hintText: 'Goal/ Description',
                  controller: _descController,
                ),
                Container(
                  height: 58.h,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.grey1),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedChallenge,
                      hint: AppText(
                        'Challenge',
                        15.sp,
                        4,
                        color: AppColors.grey2,
                      ),
                      isExpanded: true,
                      items:
                          _challengeOptions
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e,
                                  child: AppText(
                                    e,
                                    15.sp,
                                    5,
                                    color: AppColors.black,
                                  ),
                                ),
                              )
                              .toList(),
                      onChanged: (val) {
                        setState(() {
                          _selectedChallenge = val;
                          _selectedUnit =
                              val != null ? _challengeUnit[val] : null;
                        });
                      },
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 1,
                      child: AppInputField(
                        hintText: 'Quantity',
                        controller: _quantityController,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    XMargin(8.sp),
                    Expanded(
                      flex: 1,
                      child: Container(
                        height: 58.h,
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(color: AppColors.grey1),
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: AppText(
                            _selectedUnit ?? 'Unit',
                            15.sp,
                            4,
                            color:
                                _selectedUnit == null
                                    ? AppColors.grey2
                                    : AppColors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: _pickStartDate,
                        child: Container(
                          height: 58.h,
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: AppColors.grey1),
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: AppText(
                              _startDate == null
                                  ? 'Start date'
                                  : '${_startDate!.day}/${_startDate!.month}/${_startDate!.year}',
                              15.sp,
                              4,
                              color:
                                  _startDate == null
                                      ? AppColors.grey2
                                      : AppColors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                    XMargin(8.sp),
                    Expanded(
                      child: GestureDetector(
                        onTap: _startDate == null ? null : _pickEndDate,
                        child: Container(
                          height: 58.h,
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: AppColors.grey1),
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: AppText(
                              _endDate == null
                                  ? 'Ends date'
                                  : '${_endDate!.day}/${_endDate!.month}/${_endDate!.year}',
                              15.sp,
                              4,
                              color:
                                  _endDate == null
                                      ? AppColors.grey2
                                      : AppColors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (isInvalidDate)
                  Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: Row(
                      children: [
                        AppText(
                          'End date must be after start date',
                          13.sp,
                          5,
                          color: AppColors.red,
                        ),
                      ],
                    ),
                  ),
                YMargin(10.h),
                Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 10.h,
                    horizontal: 10.w,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.grey1),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          value: 'Private',
                          groupValue: _groupType,
                          onChanged: (val) {
                            setState(() {
                              _groupType = val!;
                            });
                          },
                          title: AppText(
                            'Private group',
                            15.sp,
                            6,
                            color: AppColors.black,
                            align: TextAlign.left,
                          ),
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          value: 'Public',
                          groupValue: _groupType,
                          onChanged: (val) {
                            setState(() {
                              _groupType = val!;
                            });
                          },
                          title: AppText(
                            'Public group',
                            15.sp,
                            6,
                            color: AppColors.black,
                            align: TextAlign.left,
                          ),
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ],
                  ),
                ),
                YMargin(10.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    vertical: 10.h,
                    horizontal: 10.w,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.grey1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        'Choose theme color',
                        14.sp,
                        5,
                        color: AppColors.grey3,
                        align: TextAlign.left,
                      ),
                      SizedBox(height: 10.h),
                      Wrap(
                        spacing: 12.w,
                        runSpacing: 10.sp,
                        children:
                            _themeColors.map((color) {
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedColor = color;
                                  });
                                },
                                child: Container(
                                  width: 33.sp,
                                  height: 33.sp,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.white,
                                    border:
                                        _selectedColor == color
                                            ? Border.all(
                                              color: _selectedColor!,
                                              width: 2,
                                            )
                                            : null,
                                  ),
                                  child: Center(
                                    child: Container(
                                      width: 28.sp,
                                      height: 28.sp,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: color,
                                        border: Border.all(
                                          color: AppColors.white,
                                          width: 2,
                                        ),
                                      ),
                                      child:
                                          _selectedColor == color
                                              ? const Icon(
                                                Icons.check,
                                                color: Colors.white,
                                                size: 18,
                                              )
                                              : null,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                      ),
                    ],
                  ),
                ),
                YMargin(40.h),
                AppButton(
                  label: 'Create',
                  onPressed: () {
                    context.pushNamed(
                      ViewChallengeGroupPage.routeName,
                      arguments: ViewChallengeGroupArgument(
                        imagePath: _selectedImage!.path,
                        unit: _selectedUnit!,
                        imageType: ImageType.memory,
                        description: _descController.text,
                        createdDate: _startDate!,
                        quantity: _quantityController.text,
                        endDate: _endDate!,
                        invitedMembers: [],
                      ),
                    );
                  },
                  color: const Color(0xFF8B8175),
                  fontWeight: 6,
                  fontSize: 18.sp,
                  height: 56.h,
                  borderRadius: 32.r,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
