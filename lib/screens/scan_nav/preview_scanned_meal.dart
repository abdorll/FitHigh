import 'dart:io'; // Import dart:io for File
import 'package:fithigh/theme/colors.dart';
import 'package:fithigh/utils/extensions.dart';
import 'package:fithigh/widgets/app_icon.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:fithigh/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PreviewScannedMealScreen extends StatefulWidget {
  static const String routeName = "/previewScannedMealScreen";

  final File imageFile;

  const PreviewScannedMealScreen({super.key, required this.imageFile});

  @override
  State<PreviewScannedMealScreen> createState() =>
      _PreviewScannedMealScreenState();
}

class _PreviewScannedMealScreenState extends State<PreviewScannedMealScreen> {
  int quantity = 1; // State for the quantity picker

  // Placeholder data based on the screenshot
  final String mealName = "Raspberry almond butter bowl";
  // Note: The screenshot doesn't have a description text field,
  // but the previous version did. I'll keep a description variable
  // in case you need it later, but it's not displayed in this layout.
  final String mealDescription =
      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.";

  final int calories = 500;
  final int carbs = 50;
  final int fat = 10;
  final int protein = 40;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Background color behind the image
      body: Stack(
        children: [
          // Full-width image at the top
          Positioned.fill(
            child: Image.file(widget.imageFile, fit: BoxFit.cover),
          ),

          // Gradient Overlay (Optional, for better readability of top icons)
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black54, // Darker at the top
                    Colors.transparent, // Transparent towards the bottom
                  ],
                  stops: [0.0, 0.3], // Adjust gradient stops as needed
                ),
              ),
            ),
          ),

          // Top bar with icons
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Back Arrow
                    GestureDetector(
                      onTap: () {
                        context.pop();
                      },
                      child: Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 24.sp,
                      ),
                    ),
                    // Three-dot icon
                    Icon(Icons.more_horiz, color: Colors.white, size: 24.sp),
                  ],
                ),
              ),
            ),
          ),

          // Content Card
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.all(24.sp),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.r),
                  topRight: Radius.circular(24.r),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize:
                    MainAxisSize.min, // Make column take minimum height
                children: [
                  // Meal Name
                  AppText(mealName, 20.sp, 7, color: Colors.black),
                  YMargin(24.sp),

                  // Nutritional Info Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Calories
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText("Calories", 14.sp, 5, color: AppColors.grey3),
                          YMargin(4.sp),
                          RichText(
                            // Using RichText to style "kcal" smaller
                            text: TextSpan(
                              text: "$calories",
                              style: TextStyle(
                                fontSize: 18.sp,

                                color: Colors.black,
                              ),
                              children: <TextSpan>[
                                TextSpan(
                                  text: "kcal",
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.normal,
                                    color: AppColors.grey3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      // Carbs
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText("Carbs", 14.sp, 5, color: AppColors.grey3),
                          YMargin(4.sp),
                          RichText(
                            // Using RichText to style "g" smaller
                            text: TextSpan(
                              text: "$carbs",
                              style: TextStyle(
                                fontSize: 18.sp,
                                color: Colors.black,
                              ),
                              children: <TextSpan>[
                                TextSpan(
                                  text: "g",
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.normal,
                                    color: AppColors.grey3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      // Fat
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText("Fat", 14.sp, 5, color: AppColors.grey3),
                          YMargin(4.sp),
                          RichText(
                            // Using RichText to style "g" smaller
                            text: TextSpan(
                              text: "$fat",
                              style: TextStyle(
                                fontSize: 18.sp,

                                color: Colors.black,
                              ),
                              children: <TextSpan>[
                                TextSpan(
                                  text: "g",
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.normal,
                                    color: AppColors.grey3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      // Protein
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText("Protin", 14.sp, 5, color: AppColors.grey3),
                          YMargin(4.sp),
                          RichText(
                            // Using RichText to style "g" smaller
                            text: TextSpan(
                              text: "$protein",
                              style: TextStyle(
                                fontSize: 18.sp,

                                color: Colors.black,
                              ),
                              children: <TextSpan>[
                                TextSpan(
                                  text: "g",
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.normal,
                                    color: AppColors.grey3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  YMargin(24.sp),

                  // Portions and Quantity Picker
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText("Portions", 18.sp, 6, color: Colors.black),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.sp),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.grey1),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (quantity > 1) {
                                  setState(() {
                                    quantity--;
                                  });
                                }
                              },
                              child: Container(
                                height: 30.sp,
                                width: 30.sp,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(10.sp),
                                ),
                                child: Center(child: AppIcon(Icons.remove)),
                              ),
                            ),
                            XMargin(12.sp),
                            AppText(
                              quantity.toString(),
                              40.sp,
                              6,
                              color: Colors.black,
                            ),
                            XMargin(12.sp),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  quantity++;
                                });
                              },
                              child: Container(
                                height: 30.sp,
                                width: 30.sp,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(10.sp),
                                ),
                                child: Center(child: AppIcon(Icons.add)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  YMargin(16.sp),

                  // Description Text (using the placeholder description)
                  AppText(
                    mealDescription,
                    14.sp,
                    6,
                    color: AppColors.grey3,
                    align: TextAlign.left, // Align text left
                  ),
                  YMargin(30.sp),

                  // Done Button (positioned at the bottom)
                  // Placed inside the column and centered with a Container or Center
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        // TODO: Implement Done action (e.g., save meal)
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black, // Black button color
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            30.r,
                          ), // Rounded corners
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 100.w,
                          vertical: 14.h,
                        ), // Button padding
                        minimumSize: Size(
                          double.infinity,
                          50.h,
                        ), // Make button full width
                      ),
                      child: AppText("Done", 18.sp, 6, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
