import 'dart:io';
import 'package:fithigh/screens/all_navs/all_navs.dart';
import 'package:fithigh/screens/auth_screens/check_your_mail.dart';
import 'package:fithigh/screens/challenge_nav/create_group_challenge.dart';
import 'package:fithigh/screens/challenge_nav/create_personal_challenge.dart';
import 'package:fithigh/screens/challenge_nav/view_challenge_group.dart';
import 'package:fithigh/screens/challenge_nav/view_personal_challenge.dart';
import 'package:fithigh/screens/scan_nav/preview_scanned_meal.dart';
import 'package:fithigh/screens/auth_screens/signin_screen.dart';
import 'package:fithigh/screens/onboarding_screens/aall_onboarding_page.dart';
import 'package:fithigh/screens/auth_screens/signup_screen.dart';
import 'package:fithigh/screens/intro_screens/splash_screen.dart';
import 'package:fithigh/screens/intro_screens/welcome_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fithigh/screens/scan_nav/scan_options_nav.dart';

class AppRoutes {
  static Route onGenerateRoute(RouteSettings settings) {
    var arg = settings.arguments;
    return switch (settings.name) {
      '/' => screenOf(screenName: SplashScreen()),

      WelcomeScreen.routeName => screenOf(screenName: WelcomeScreen()),
      SignupScreen.routeName => screenOf(screenName: SignupScreen()),
      AllNavs.routeName => screenOf(screenName: AllNavs()),
      AllOnboardingPages.routeName => screenOf(
        screenName: AllOnboardingPages(
          allOnboardingPageArgument: arg as AllOnboardingPageArgument,
        ),
      ),
      ScanOptionsPage.routeName => screenOf(screenName: ScanOptionsPage()),
      CreatePersonalChallengePage.routeName => screenOf(
        screenName: CreatePersonalChallengePage(),
      ),
      CreateGroupChallengePage.routeName => screenOf(
        screenName: CreateGroupChallengePage(),
      ),

      ViewChallengeGroupPage.routeName => screenOf(
        screenName: ViewChallengeGroupPage(
          args: arg as ViewChallengeGroupArgument,
        ),
      ),
      ViewPersonalChallengePage.routeName => screenOf(
        screenName: ViewPersonalChallengePage(
          args: arg as ViewPersonalChallengeArgument,
        ),
      ),

      PreviewScannedMealScreen.routeName => screenOf(
        screenName: PreviewScannedMealScreen(imageFile: arg as File),
      ),
      CheckYourMailScreen.routeName => screenOf(screenName: CheckYourMailScreen()), 
      SigninScreen.routeName => screenOf(screenName: SigninScreen()),
      _ => screenOf(screenName: SigninScreen()),
      
    };
  }
}

PageRoute screenOf({required Widget screenName}) {
  return switch (Platform.isIOS) {
    true => CupertinoPageRoute(builder: (context) => screenName),
    _ => MaterialPageRoute(builder: (context) => screenName),
  };
}
