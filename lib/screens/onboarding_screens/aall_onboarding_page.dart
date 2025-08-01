import 'package:fithigh/controllers/auth_controllers/signup_controlelr.dart';
import 'package:fithigh/screens/all_navs/all_navs.dart';
import 'package:fithigh/screens/auth_screens/check_your_mail.dart';
import 'package:fithigh/screens/onboarding_screens/age_screen.dart';
import 'package:fithigh/screens/onboarding_screens/height_and_weight_screen.dart';
import 'package:fithigh/screens/onboarding_screens/how_fast_to_lose_weight.dart';
import 'package:fithigh/screens/onboarding_screens/how_often_workout.dart';
import 'package:fithigh/screens/onboarding_screens/last_onboarding_screen.dart';
import 'package:fithigh/screens/onboarding_screens/gender_screen.dart';
import 'package:fithigh/screens/onboarding_screens/how_much_of_weight_loss_screen.dart';
import 'package:fithigh/theme/colors.dart';
import 'package:fithigh/utils/extensions.dart';
import 'package:fithigh/widgets/app_button.dart';
import 'package:fithigh/widgets/app_icon.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:fithigh/widgets/app_text.dart';
import 'package:fithigh/widgets/loading_overlay.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllOnboardingPageArgument {
  final String email;
  final String password;
  final String firstName;
  final String lastName;

  AllOnboardingPageArgument({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
  });
}

class AllOnboardingPages extends ConsumerStatefulWidget {
  static const String routeName = "/allOnboardingPages";
  final AllOnboardingPageArgument allOnboardingPageArgument;
  const AllOnboardingPages({
    super.key,
    required this.allOnboardingPageArgument,
  });
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AllOnboardingPagesState();
}

class _AllOnboardingPagesState extends ConsumerState<AllOnboardingPages>
    with SingleTickerProviderStateMixin {
  late PageController pageController;
  int currentPage = 1;
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    pageController = PageController();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _colorAnimation = ColorTween(
      begin: AppColors.orange,
      end: AppColors.orange,
    ).animate(_controller);

    _controller.forward();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String gender = "", dateOfBirth = "";
    double height = 0,
        weight = 0,
        targetWeightLoss = 0,
        targetLossPerWeek = 0,
        weightLossFactor = 0;
    final List<Widget> onboardingPages = [
      GenderScreen(onChanged: (val) => gender = val),
      AgeScreen(onChanged: (val) => dateOfBirth = val),
      HeightAndWeightScreen(
        onChanged: (value) {
          height = value.$1.toDouble();
          weight = value.$2.toDouble();
        },
      ),
      WeightLossScreen(onChanged: (val) => targetWeightLoss = val.toDouble()),
      HowFastToLoseWeightScreen(
        onChanged: (val) => targetLossPerWeek = val.toDouble(),
      ),
      HowOftenWorkoutScreen(onChanged: (val) => weightLossFactor = val),
      LastOnboardingScreen(),
    ];

    if (context.mounted) {
      ref.handleToast(
        context: context,
        provider: signupControllerProvider,
        onSuccess: () {
          context.showInfo("Check your message inbox for an OTP", context);
          context.pushNamedAndRemoveUntil(CheckYourMailScreen.routeName);
        },
      );
    }

    return PopScope(
      canPop: ref.watch(signupControllerProvider) is! AsyncLoading,
      child: SafeArea(
        child: Scaffold(
          body: Padding(
            padding:
                currentPage == onboardingPages.length
                    ? EdgeInsets.zero
                    : EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Column(
              children: [
                Expanded(
                  flex: 9,
                  child: Column(
                    children: [
                      Padding(
                        padding:
                            currentPage != onboardingPages.length
                                ? EdgeInsets.zero
                                : EdgeInsets.symmetric(
                                  horizontal: 20.w,
                                ).add(EdgeInsets.only(top: 16.h)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              flex: 1,
                              child: Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      if (currentPage == 1) {
                                        context.pop();
                                      } else {
                                        pageController.animateToPage(
                                          currentPage - 1,
                                          duration: Duration(milliseconds: 200),
                                          curve: Curves.easeInOut,
                                        );
                                      }
                                    },
                                    child: AppIcon(
                                      Icons.arrow_back_ios_new_rounded,
                                      size: 22.sp,
                                      color: AppColors.buttonColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 7,
                              child: Center(
                                child: AppText(
                                  'Intro',
                                  18.sp,
                                  7,
                                  color: AppColors.buttonColor,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  AppText(
                                    '$currentPage/${onboardingPages.length}',
                                    16.sp,
                                    5,
                                    color: AppColors.grey3,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      YMargin(8.h),
                      // Progress bar
                      Center(
                        child: SizedBox(
                          width: 180.w,
                          height: 8.h,
                          child: LinearProgressIndicator(
                            backgroundColor: AppColors.grey1,
                            valueColor: _colorAnimation,
                            borderRadius: BorderRadius.circular(10.r),
                            value: (currentPage / onboardingPages.length),
                          ),
                        ),
                      ),
                      YMargin(24.h),
                      Expanded(
                        child: PageView(
                          physics: NeverScrollableScrollPhysics(),
                          controller: pageController,
                          children: onboardingPages,
                          onPageChanged: (value) {
                            setState(() {
                              currentPage = value + 1;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding:
                            currentPage != onboardingPages.length
                                ? EdgeInsets.zero
                                : EdgeInsets.symmetric(horizontal: 20.w),
                        child: AppButton(
                          label:
                              currentPage == onboardingPages.length
                                  ? "Finish"
                                  : 'Continue',
                          onPressed: () {
                            // LoadingOverlay.show(context);
                            if (currentPage == onboardingPages.length) {
                              ref
                                  .read(signupControllerProvider.notifier)
                                  .signup(
                                    email:
                                        widget.allOnboardingPageArgument.email,
                                    password:
                                        widget
                                            .allOnboardingPageArgument
                                            .password,
                                    firstName:
                                        widget
                                            .allOnboardingPageArgument
                                            .firstName,
                                    lastName:
                                        widget
                                            .allOnboardingPageArgument
                                            .lastName,
                                    gender: gender,
                                    dateOfBirth: dateOfBirth,
                                    height: height.toInt(),
                                    weight: weight.toInt(),
                                    targetWeightLoss: targetWeightLoss.toInt(),
                                    targetLossPerWeek: targetLossPerWeek,
                                    weightLossFactor: weightLossFactor,
                                  );
                            } else {
                              pageController.animateToPage(
                                currentPage,
                                duration: Duration(milliseconds: 200),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                          height: 60.h,
                          fontSize: 18.sp,
                          borderRadius: 32.r,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
