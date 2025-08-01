import 'package:fithigh/theme/colors.dart';
import 'package:fithigh/widgets/app_icon.dart';
import 'package:fithigh/widgets/app_spacing.dart';
import 'package:fithigh/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class MeNavScreen extends StatefulWidget {
  const MeNavScreen({super.key});

  @override
  State<MeNavScreen> createState() => _MeNavScreenState();
}

class _MeNavScreenState extends State<MeNavScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Simulated data for each week/month (replace with your real data source)
  final List<List<double>> allWeeksData = [
    [12, 16, 40, 38, 40, 10, 18], // This week (most recent)
    [10, 14, 35, 30, 32, 8, 15], // Last week
    [8, 12, 30, 28, 25, 6, 10], // 2 weeks ago
  ];
  final List<List<double>> allMonthsData = [
    // This month (most recent, 30 days)
    [
      12,
      15,
      20,
      18,
      25,
      30,
      28,
      22,
      19,
      24,
      27,
      30,
      32,
      29,
      25,
      20,
      18,
      15,
      12,
      10,
      8,
      15,
      20,
      25,
      30,
      28,
      22,
      19,
      24,
      27,
    ],
    // Last month (30 days)
    [
      10,
      12,
      18,
      15,
      20,
      25,
      22,
      18,
      15,
      20,
      23,
      25,
      28,
      24,
      20,
      18,
      16,
      14,
      12,
      10,
      8,
      12,
      18,
      22,
      25,
      23,
      20,
      18,
      20,
      22,
    ],
  ];

  int currentWeekIndex = 0; // 0 = this week, 1 = last week, etc.
  int currentMonthIndex = 0; // 0 = this month, 1 = last month, etc.

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  // --- Date helpers ---

  DateTime get today => DateTime.now();

  // Get the first day of the week for a given week offset (0 = this week, 1 = last week, etc.)
  DateTime getFirstDayOfWeek(int weekOffset) {
    final now = today;
    final weekday = now.weekday; // 1 = Monday, 7 = Sunday
    final startOfWeek = now.subtract(
      Duration(days: weekday - 1 + 7 * weekOffset),
    );
    return DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);
  }

  DateTime getLastDayOfWeek(int weekOffset) {
    final firstDay = getFirstDayOfWeek(weekOffset);
    return firstDay.add(const Duration(days: 6));
  }

  // Get the first day of the month for a given month offset (0 = this month, 1 = last month, etc.)
  DateTime getFirstDayOfMonth(int monthOffset) {
    final now = today;
    final thisMonth = DateTime(now.year, now.month - monthOffset, 1);
    return thisMonth;
  }

  DateTime getLastDayOfMonth(int monthOffset) {
    final firstDay = getFirstDayOfMonth(monthOffset);
    final nextMonth = DateTime(firstDay.year, firstDay.month + 1, 1);
    return nextMonth.subtract(const Duration(days: 1));
  }

  // --- Chart builders ---

  Widget _buildWeeklyBarChart(List<double> weekData) {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: 50,
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              return BarTooltipItem(
                '${['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][group.x]}: ${rod.toY.toInt()} kcal',
                const TextStyle(color: Colors.white),
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                return Text(
                  days[value.toInt()],
                  style: const TextStyle(fontSize: 12),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        barGroups: List.generate(weekData.length, (i) {
          return BarChartGroupData(
            x: i,
            barRods: [
              BarChartRodData(
                toY: weekData[i],
                color: Colors.deepPurple,
                width: 18,
                borderRadius: BorderRadius.circular(6),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildMonthlyLineChart(List<double> monthData, int daysToShow) {
    return LineChart(
      LineChartData(
        minX: 0,
        maxX: (daysToShow - 1).toDouble(),
        minY: 0,
        maxY: 50,
        clipData: FlClipData.none(),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (touchedSpots) {
              return touchedSpots.map((spot) {
                return LineTooltipItem(
                  'Day ${spot.x.toInt() + 1}: ${spot.y.toInt()} kcal',
                  const TextStyle(color: Colors.white),
                );
              }).toList();
            },
          ),
        ),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 4,
              getTitlesWidget: (value, meta) {
                if (value % 4 == 0) {
                  return Text(
                    '${value.toInt() + 1}',
                    style: const TextStyle(fontSize: 10),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: List.generate(
              daysToShow,
              (i) => FlSpot(i.toDouble(), monthData[i]),
            ),
            isCurved: true,
            color: Colors.deepPurple,
            barWidth: 3,
            dotData: FlDotData(show: true),
          ),
        ],
      ),
    );
  }

  // --- UI for date range and navigation ---

  Widget _buildDateRangeAndArrows({required bool isWeek}) {
    String label;
    bool canGoBack, canGoForward;
    VoidCallback? onBack, onForward;

    if (isWeek) {
      final firstDay = getFirstDayOfWeek(currentWeekIndex);
      final lastDay = getLastDayOfWeek(currentWeekIndex);
      final dateFormat = DateFormat('MMM d');
      label = '${dateFormat.format(firstDay)} – ${dateFormat.format(lastDay)}';
      canGoBack = currentWeekIndex < allWeeksData.length - 1;
      canGoForward = currentWeekIndex > 0;
      onBack = canGoBack ? () => setState(() => currentWeekIndex++) : null;
      onForward =
          canGoForward ? () => setState(() => currentWeekIndex--) : null;
    } else {
      final firstDay = getFirstDayOfMonth(currentMonthIndex);
      label = DateFormat('MMMM yyyy').format(firstDay);
      canGoBack = currentMonthIndex < allMonthsData.length - 1;
      canGoForward = currentMonthIndex > 0;
      onBack = canGoBack ? () => setState(() => currentMonthIndex++) : null;
      onForward =
          canGoForward ? () => setState(() => currentMonthIndex--) : null;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: onBack,
          color: canGoBack ? Colors.black : Colors.grey[300],
          padding: EdgeInsets.zero,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: AppText(label, 16.sp, 6),
        ),
        IconButton(
          icon: const Icon(Icons.arrow_forward_ios_rounded),
          onPressed: onForward,
          color: canGoForward ? Colors.black : Colors.grey[300],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWeekTab = _tabController.index == 0;
    final weekData = allWeeksData[currentWeekIndex];
    final monthData = allMonthsData[currentMonthIndex];
    final totalWeekCalories = weekData.reduce((a, b) => a + b).toInt();
    final totalMonthCalories = monthData.reduce((a, b) => a + b).toInt();

    // Only show up to today for the current month
    int daysToShow;
    if (currentMonthIndex == 0) {
      daysToShow = today.day;
    } else {
      daysToShow = monthData.length;
    }
    final visibleMonthData = monthData.sublist(0, daysToShow);
    final totalVisibleMonthCalories = visibleMonthData.reduce((a, b) => a + b).toInt();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 10),
            const Text(
              'Track Your Progress',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            // Chart Tabs
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TabBar(
                  controller: _tabController,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: Colors.black,
                  onTap: (_) => setState(() {}),
                  tabs: const [Tab(text: 'Week'), Tab(text: 'Month')],
                ),
                _buildDateRangeAndArrows(isWeek: isWeekTab),
                SizedBox(
                  height: 250.sp,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      TabBarView(
                        physics: const NeverScrollableScrollPhysics(),
                        controller: _tabController,
                        children: [
                          _buildWeeklyBarChart(weekData),
                          _buildMonthlyLineChart(monthData, daysToShow),
                        ],
                      ),
                      Positioned(
                        top: 10.sp,
                        child: Container(
                          padding: EdgeInsets.all(
                            7.r,
                          ).add(EdgeInsets.symmetric(vertical: -3.sp)),
                          decoration: BoxDecoration(
                            color: Color.lerp(
                              AppColors.litePink,
                              AppColors.white,
                              0.1,
                            ),
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AppIcon(
                                Icons.bolt,
                                color: AppColors.red,
                                size: 17.sp,
                              ),
                              XMargin(4.sp),
                              AppText(
                                isWeekTab
                                    ? '$totalWeekCalories kcal'
                                    : '$totalVisibleMonthCalories kcal',
                                14.sp,
                                5,
                                color: AppColors.grey3,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            const Text(
              'Overall progress',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            // Circular progress (static for demo)
            Center(
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 160,
                        height: 160,
                        child: CircularProgressIndicator(
                          value: 398 / 400,
                          strokeWidth: 10,
                          backgroundColor: Colors.grey[200],
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.deepPurple,
                          ),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.person,
                            size: 40,
                            color: Colors.deepPurple,
                          ),
                          SizedBox(height: 8),
                          Text(
                            '400 kcal loss goal',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Keep progressing',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Progress looks good on you. Stay with it, you're building something great!",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
