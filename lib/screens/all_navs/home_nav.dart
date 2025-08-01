import 'package:fithigh/models/scanned_food_model.dart';
import 'package:fithigh/utils/images.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/app_text.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_button.dart';
import '../../theme/colors.dart';
import 'package:fl_chart/fl_chart.dart';

class HomePageNav extends StatefulWidget {
  const HomePageNav({super.key});

  @override
  State<HomePageNav> createState() => _HomePageNavState();
}

class _HomePageNavState extends State<HomePageNav>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation,
      proteinColorTween,
      carbsColorTween,
      fatsColorTween;

  @override
  void initState() {
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _colorAnimation = ColorTween(
      begin: AppColors.orange,
      end: AppColors.orange,
    ).animate(_controller);

    proteinColorTween = ColorTween(
      begin: AppColors.dgreen,
      end: AppColors.dgreen,
    ).animate(_controller);

    carbsColorTween = ColorTween(
      begin: AppColors.blue,
      end: AppColors.blue,
    ).animate(_controller);

    fatsColorTween = ColorTween(
      begin: AppColors.red,
      end: AppColors.red,
    ).animate(_controller);

    _controller.forward();
    super.initState();
  }

  List<ScannedFood> scannedFoods = [
    ScannedFood(
      cal: 398,
      carbs: 25,
      date: "Thursday, 12th of may 2025",
      fats: 15,
      foodUrl: AppImage.food1,
      name: "Cheese cauliflower pickles",
      protein: 20,
    ),
    ScannedFood(
      cal: 398,
      carbs: 25,
      date: "Thursday, 12th of may 2025",
      fats: 15,
      foodUrl: AppImage.food1,
      name: "Cheese cauliflower pickles",
      protein: 20,
    ),
    ScannedFood(
      cal: 398,
      carbs: 25,
      date: "Thursday, 12th of may 2025",
      fats: 15,
      foodUrl: AppImage.food1,
      name: "Cheese cauliflower pickles",
      protein: 20,
    ),
  ];

  List<Color> foodColorList = [
    AppColors.liteYellow,
    AppColors.liteGreen,
    AppColors.litePink,
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          headingGreetingSection(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              children: [
                // Row(
                //   children: [
                //     AppText(
                //       "Your ovarral progress",
                //       13.sp,
                //       5,
                //       color: AppColors.black,
                //     ),
                //   ],
                // ),
                // YMargin(3.sp),
                // LinearProgressIndicator(
                //   backgroundColor: Color.lerp(
                //     _colorAnimation.value,
                //     Colors.white,
                //     0.8,
                //   ),
                //   valueColor: _colorAnimation,
                //   minHeight: 10.sp,
                //   borderRadius: BorderRadius.circular(20.r),
                //   value: 0.6,
                // ),
                // YMargin(7.sp),
                weeklyTips(),
                YMargin(10.sp),
                thisWeekProgress(),
                YMargin(10.sp),
                Row(children: [AppText("Recently scanned meals", 16.sp, 7)]),
                YMargin(10.sp),
                ...List.generate(3, (index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 15.sp),
                    width: double.infinity,
                    padding: EdgeInsets.all(20.sp),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      color: foodColorList[index],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppText(scannedFoods[index].name, 15.sp, 5),
                            Container(
                              padding: EdgeInsets.all(
                                7.r,
                              ).add(EdgeInsets.symmetric(vertical: -3.sp)),
                              decoration: BoxDecoration(
                                color: Color.lerp(
                                  foodColorList[index],
                                  AppColors.white,
                                  0.8,
                                ),
                                borderRadius: BorderRadius.circular(15.r),
                              ),
                              child: Row(
                                children: [
                                  AppIcon(
                                    Icons.bolt,
                                    color: AppColors.red,
                                    size: 17.sp,
                                  ),
                                  XMargin(4.sp),
                                  AppText(
                                    '${scannedFoods[index].cal} kcal',
                                    14.sp,
                                    5,
                                    color: AppColors.grey3,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            AppText(
                              scannedFoods[index].date,
                              11.sp,
                              4,
                              color: AppColors.grey3,
                            ),
                          ],
                        ),
                        YMargin(10.sp),
                        Image.asset(scannedFoods[index].foodUrl),
                        YMargin(10.sp),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.sp),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(
                              3,
                              (index) => Expanded(
                                flex: 1,
                                child: Container(
                                  margin: EdgeInsets.all(2.5.sp),
                                  padding: EdgeInsets.all(4.sp).add(
                                    EdgeInsets.symmetric(
                                      horizontal: 5.sp,
                                      vertical: 5.sp,
                                    ),
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: Column(
                                    children: [
                                      AppText(
                                        "${switch (index) {
                                          0 => scannedFoods[index].protein,
                                          1 => scannedFoods[index].carbs,
                                          _ => scannedFoods[index].fats,
                                        }} kg",
                                        16.sp,
                                        5,
                                      ),
                                      YMargin(5.sp),
                                      AppText(
                                        switch (index) {
                                          0 => "Protein",
                                          1 => "Carbohydrate",
                                          _ => "Fats",
                                        }.toString(),
                                        11.sp,
                                        4,
                                        color: AppColors.grey3,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget thisWeekProgress() {
    // Example data, replace with your real values
    final int progressKcal = 5000;
    final int remainingKcal = 32500;
    // The percentage shown in the center is the total progress, not related to macros
    // Let's assume the 65% in the screenshot is a separate metric, or derived from the total/goal.
    // For now, we'll use a static 65% as in the screenshot.
    final double centerPercentage = 0.65;

    final macroData = [
      {'label': 'Protein', 'percent': 25, 'color': Color(0xFFFFC1C1)},
      {
        'label': 'Carbohydrate',
        'percent': 55,
        'color': Color(0xFFFFB74D),
      },
      {'label': 'Fats', 'percent': 30, 'color': Color(0xFF448AFF)},
    ];

    return Container(
      padding: EdgeInsets.all(10.sp),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.grey1),
            borderRadius: BorderRadius.circular(20.r),
          ),
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                                  children: [
                  AppText("Progress this week", 14.sp, 5),
                  YMargin(2.sp),
                  AppText("$progressKcal kcal", 28.sp, 9),
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,

                children: [
                                    Row(
                                      children: [
                                        AppText(
                        "$remainingKcal kcal",
                        18.sp,
                        8,
                        color: Color(0xFFFFB74D),
                      ),
                      XMargin(4.sp),
                      AppText("remaining to burn", 13.sp, 6),
                    ],
                  ),
                  YMargin(2.sp),
                  AppText(
                    "🔥this week",
                    13.sp,
                    4,
                    color: AppColors.grey2,
                    align: TextAlign.right,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
          YMargin(10.sp),
          Row(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: 5.sp,
                ).add(EdgeInsets.symmetric(vertical: 10.sp)),
                child: SizedBox(
                  width: 120.sp,
                  height: 120.sp,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      PieChart(
                        duration: const Duration(milliseconds: 500),
                        PieChartData(
                          sectionsSpace: 2,
                          centerSpaceRadius: 50.sp,
                          sections:
                              macroData.map((macro) {
                                return PieChartSectionData(
                                  color: macro['color'] as Color,
                                  value:
                                      (macro['percent'] as int)
                                          .toDouble(), // Use the percentage as the value
                                  title:
                                      '', // We show the percentage in the center text, not on the slice
                                  radius:
                                      20.sp, // Controls the thickness of the donut ring
                                  titleStyle: const TextStyle(
                                    fontSize: 0, // Hide default title
                                  ),
                                );
                              }).toList(),
                        ),
                      ),
                      // Center food image and percentage text
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize:
                            MainAxisSize.min, // Use minimum space needed
                        children: [
                          Image.asset(AppImage.food, height: 50.sp),
                          AppText(
                            "${(centerPercentage * 100).toInt()}%",
                            27.sp,
                            8,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.only(left: 30.sp),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...macroData.map(
                      (macro) => Padding(
                        padding: EdgeInsets.symmetric(vertical: 3.sp),
                        child: Row(
                          children: [
                            Container(
                              width: 11.sp,
                              height: 11.sp,
                              decoration: BoxDecoration(
                                color: macro['color'] as Color,
                                shape: BoxShape.circle,
                              ),
                            ),
                            XMargin(10.sp),
                            AppText("${macro['percent']}%", 15.sp, 7),
                            XMargin(5.sp),
                            AppText(
                              "${macro['label']}%",
                              14.sp,
                              5,
                              color: AppColors.grey3,
                            ),
                          ],
                        ),
                      ),
                    ), // Add .toList() here
                      ],
                    ),
                  ),
            ],
          ),
        ],
        ),
    );
  }

  Container weeklyTips() {
    return Container(
      padding: EdgeInsets.all(10.sp),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.grey1),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Image.asset(AppImage.weeklyTipsIcon, height: 50.sp),
          XMargin(10.sp),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText('Weekly tips', 13.sp, 5, color: AppColors.black),
                YMargin(3.sp),
                AppText(
                  'Eat high protein meals to balance your diet for this week',
                  12.sp,
                  4,
                  color: AppColors.grey3,
                  align: TextAlign.left,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget headingGreetingSection() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    'Good afternoon!',
                    17.sp,
                    7,
                    color: AppColors.buttonColor,
                  ),
                  YMargin(2.h),
                  AppText(
                    '101,161 people are also thriving today',
                    13.sp,
                    4,
                    color: AppColors.grey3,
                  ),
                ],
              ),
              const Spacer(),
              Image.asset(AppImage.notificationIcon, height: 22.sp),
            ],
          ),
        ),
        Divider(),
      ],
    );
  }

  Widget _challengeCard({
    required String image,
    required String label,
    required bool joined,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          children: [
            CircleAvatar(backgroundImage: AssetImage(image), radius: 24.r),
            YMargin(8.h),
            AppText(
              label,
              12.sp,
              6,
              color: AppColors.buttonColor,
              align: TextAlign.center,
            ),
            YMargin(8.h),
            AppButton(
              label: joined ? 'Join' : 'Join',
              onPressed: () {},
              height: 32.h,
              fontSize: 13.sp,
              borderRadius: 16.r,
              padding: EdgeInsets.symmetric(horizontal: 8.w),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mealCard({
    required Color color,
    required String image,
    required String title,
    required String date,
    required String kcal,
    required List<String> macros,
    required List<String> macroLabels,
    required double rating,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              child: Row(
                children: [
                  AppText(title, 16.sp, 7, color: AppColors.buttonColor),
                  const Spacer(),
                  AppIcon(
                    Icons.local_fire_department_rounded,
                    color: AppColors.red,
                    size: 18.sp,
                  ),
                  XMargin(4.w),
                  AppText(kcal, 12.sp, 6, color: AppColors.red),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: AppText(date, 12.sp, 4, color: AppColors.grey3),
            ),
            YMargin(8.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: Image.asset(
                image,
                width: double.infinity,
                height: 120.h,
                fit: BoxFit.cover,
              ),
            ),
            YMargin(8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                macros.length,
                (i) => _macroBox(macros[i], macroLabels[i]),
              ),
            ),
            YMargin(8.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Row(
                children: [
                  AppIcon(
                    Icons.star_rounded,
                    color: AppColors.yellow,
                    size: 18.sp,
                  ),
                  XMargin(4.w),
                  AppText(
                    rating.toString(),
                    14.sp,
                    6,
                    color: AppColors.buttonColor,
                  ),
                  const Spacer(),
                  AppIcon(
                    Icons.bookmark_border_rounded,
                    color: AppColors.grey3,
                    size: 18.sp,
                  ),
                ],
              ),
            ),
            YMargin(8.h),
          ],
        ),
      ),
    );
  }

  Widget _macroBox(String value, String label) {
    return Column(
      children: [
        AppText(value, 14.sp, 7, color: AppColors.buttonColor),
        YMargin(2.h),
        AppText(label, 12.sp, 4, color: AppColors.grey3),
      ],
    );
  }
}
