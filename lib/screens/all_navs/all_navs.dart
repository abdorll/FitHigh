import 'package:fithigh/screens/challenge_nav/all_tabs.dart';
import 'package:fithigh/screens/all_navs/me_nav.dart';
import 'package:fithigh/screens/scan_nav/scan_options_nav.dart';
import 'package:fithigh/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../theme/colors.dart';
import 'home_nav.dart';

class AllNavs extends StatefulWidget {
  static const String routeName = "/AllNavs";
  const AllNavs({super.key});

  @override
  State<AllNavs> createState() => _AllNavsState();
}

class _AllNavsState extends State<AllNavs> {
  int _selectedIndex = 0;
  List<MapEntry<String, MapEntry<int, String>>> navItems = [
    MapEntry<String, MapEntry<int, String>>(
      "Home",
      MapEntry<int, String>(0, AppImage.homeIcon),
    ),
    MapEntry<String, MapEntry<int, String>>(
      "Scan",
      MapEntry<int, String>(1, AppImage.scanIcon),
    ),
    MapEntry<String, MapEntry<int, String>>(
      "Challenge",
      MapEntry<int, String>(2, AppImage.challengeIcon),
    ),
    MapEntry<String, MapEntry<int, String>>(
      "Me",
      MapEntry<int, String>(3, AppImage.profileIcon),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: switch (_selectedIndex) {
          0 => HomePageNav(),
          1 => ScanOptionsPage(),
          2 => ChallengeNav(),
          _ => MeNavScreen(),
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap:
            (index) => setState(() {
              _selectedIndex = index;
            }),
        selectedItemColor: AppColors.buttonColor,
        unselectedItemColor: AppColors.grey2,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedFontSize: 15.sp,
        unselectedFontSize: 15.sp,
        items:
            navItems
                .map(
                  (e) => BottomNavigationBarItem(
                    icon: Image.asset(
                      e.value.value,
                      height: 30.sp,
                      color:
                          _selectedIndex == e.value.key
                              ? AppColors.black
                              : AppColors.grey2,
                    ),
                    label: e.key,
                  ),
                )
                .toList(),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.white,
        elevation: 8,
      ),
    );
  }
}
