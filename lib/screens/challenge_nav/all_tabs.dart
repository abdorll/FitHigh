import 'package:fithigh/screens/challenge_nav/discover_tab.dart';
import 'package:fithigh/screens/challenge_nav/ongoing_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'personal_tab.dart';

class ChallengeNav extends StatefulWidget {
  const ChallengeNav({super.key});

  @override
  State<ChallengeNav> createState() => _ChallengeNavState();
}

class _ChallengeNavState extends State<ChallengeNav>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        toolbarHeight: 20.sp,
        leading: SizedBox.shrink(),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.black,
          indicatorSize: TabBarIndicatorSize.tab,
          unselectedLabelColor: Colors.black45,
          indicatorColor: Colors.black,
          tabs: const [
            Tab(text: 'Personal'),
            Tab(text: 'Discover'),
            Tab(text: 'Ongoing'),
            Tab(text: 'Badges'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          PersonalTab(),
          DiscoverTab(),
          OngoingTab(),
          SizedBox.expand(child: Center(child: Text(''))),
        ],
      ),
    );
  }
}
