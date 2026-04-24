import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/app_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/asset_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/nav_key.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/route_names.dart';
import 'package:vikin_codes_machine_test_flutter/common/themes/color_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/widgets/bottom_nav_bar/bottom_nav_bar.dart';

class DashboardScreen extends StatefulWidget {
  static const String routeName = RouteNames.dashboardScreen;
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool isOnline = false;
  @override
  Widget build(BuildContext context) {
    // final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorTheme.black,
      bottomNavigationBar: const CustomBottomNav(currentIndex: 0),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(AppConstants.padding_15),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        AssetConstants.cabzingIcon,
                        width: screenWidth * 0.4,
                      ),
                      Stack(
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                isOnline = !isOnline;
                              });
                            },
                            child: Container(
                              width: screenWidth * 0.13,
                              height: screenWidth * 0.13,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: ColorTheme.infocard,
                              ),
                              child: ClipOval(
                                child: Padding(
                                  padding: EdgeInsets.all(
                                    AppConstants.padding_6,
                                  ),
                                  child: Image.asset(
                                    AssetConstants.profileImage,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Positioned(
                            top: 2,
                            right: 2,
                            child: AnimatedContainer(
                              duration: Duration(milliseconds: 300),
                              width: AppConstants.width_12,
                              height: AppConstants.height_12,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isOnline
                                    ? ColorTheme.green
                                    : ColorTheme.orange,
                                border: Border.all(
                                  color: ColorTheme.black,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: AppConstants.height_20),

                  _revenueCard(context),
                ],
              ),
            ),

            SizedBox(height: AppConstants.height_8),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppConstants.padding_15,
                ),
                child: Column(
                  children: [
                    _infoCard(
                      context,
                      title: AppConstants.bookings,
                      titleColor: ColorTheme.infocardOne,
                      value: AppConstants.bookingsCount,
                      subtitle: AppConstants.reserved,
                      imagePath: AssetConstants.bookingsIcon,
                      color: ColorTheme.infocardOne,
                    ),

                    SizedBox(height: AppConstants.height_10),

                    _infoCard(
                      context,
                      title: AppConstants.invoices,
                      titleColor: ColorTheme.infocardTwo,
                      value: AppConstants.invoicesCount,
                      subtitle: AppConstants.rupees,
                      imagePath: AssetConstants.invoiceIcon,
                      color: ColorTheme.infocardTwo,
                      onTap: () {
                        navigatorKey.currentState?.pushNamed(
                          RouteNames.salelistScreen,
                        );
                      },
                    ),
                    SizedBox(height: AppConstants.height_10),

                    _infoCard(
                      context,
                      title: AppConstants.history,
                      titleColor: ColorTheme.greyThree,
                      value: AppConstants.historyCount,
                      subtitle: AppConstants.trips,
                      imagePath: AssetConstants.historyIcon,
                      color: ColorTheme.infocardOne,
                    ),
                    SizedBox(height: AppConstants.height_10),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _revenueCard(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      padding: EdgeInsets.all(AppConstants.padding_20),
      decoration: BoxDecoration(
        color: ColorTheme.infocard,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius_29),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        AppConstants.sar,
                        style: GoogleFonts.poppins(
                          color: ColorTheme.greyThree,
                          fontSize: AppConstants.fontSize_14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(width: AppConstants.width_4),
                      Text(
                        AppConstants.sarValue,
                        style: TextStyle(
                          color: ColorTheme.white,
                          fontSize: AppConstants.fontSize_14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        AppConstants.percentage,
                        style: TextStyle(
                          color: ColorTheme.green,
                          fontSize: AppConstants.fontSize_12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        AppConstants.thanlastMonth,
                        style: TextStyle(
                          color: ColorTheme.greyFour,
                          fontSize: AppConstants.fontSize_12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                AppConstants.revenue,
                style: TextStyle(
                  color: ColorTheme.white,
                  fontSize: AppConstants.fontSize_16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),

          SizedBox(height: AppConstants.height_20),

          Center(
            child: Text(
              AppConstants.sarwithValue,
              style: TextStyle(
                color: ColorTheme.white,
                fontSize: AppConstants.fontSize_12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),

          SizedBox(height: AppConstants.height_10),

          SizedBox(
            height: screenHeight * 0.2,
            child: LineChart(
              LineChartData(
                minX: 0,
                maxX: 8,
                minY: 0,
                maxY: 4500,

                baselineY: 0,

                backgroundColor: ColorTheme.transparent,

                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 1000,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: value == 0
                          ? ColorTheme.blueLine
                          : ColorTheme.blueLine,
                      strokeWidth: value == 0 ? 1.5 : 1,
                    );
                  },
                ),

                borderData: FlBorderData(show: false),

                titlesData: FlTitlesData(
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      interval: 1000,
                      getTitlesWidget: (value, meta) {
                        String text = '';

                        switch (value.toInt()) {
                          case 0:
                            text = AppConstants.zero;
                            break;
                          case 1000:
                            text = AppConstants.oneK;
                            break;
                          case 2000:
                            text = AppConstants.twoK;
                            break;
                          case 3000:
                            text = AppConstants.threeK;
                            break;
                          case 4000:
                            text = AppConstants.fourK;
                            break;
                        }

                        return Padding(
                          padding: EdgeInsets.only(right: AppConstants.width_8),
                          child: Text(
                            text,
                            style: TextStyle(
                              color: ColorTheme.greyFour,
                              fontSize: AppConstants.fontSize_10,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                extraLinesData: ExtraLinesData(
                  verticalLines: [
                    VerticalLine(
                      x: 3,
                      color: ColorTheme.verticalLine,
                      strokeWidth: 1.2,
                    ),
                  ],
                  horizontalLines: [
                    HorizontalLine(
                      y: 0,
                      color: ColorTheme.blueLine,
                      strokeWidth: 1.5,
                    ),
                    HorizontalLine(
                      y: -400,
                      color: ColorTheme.blueLine,
                      strokeWidth: 1,
                    ),
                  ],
                ),

                lineBarsData: [
                  LineChartBarData(
                    isCurved: true,
                    curveSmoothness: 0.35,
                    color: ColorTheme.blueCurve,
                    barWidth: 2,
                    isStrokeCapRound: true,

                    dotData: FlDotData(show: false),

                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: const [0.0, 0.9, 1.0],
                        colors: [
                          ColorTheme.blueGradient.withOpacity(0.9),
                          ColorTheme.black.withOpacity(0.3),
                          Colors.transparent,
                        ],
                      ),
                    ),

                    spots: const [
                      FlSpot(0, 150),
                      FlSpot(0.8, 2300),
                      FlSpot(1.5, 2450),
                      FlSpot(2.3, 2100),
                      FlSpot(3, 3920),
                      FlSpot(4, 2600),
                      FlSpot(4.8, 3200),
                      FlSpot(6, 2000),
                      FlSpot(7, 2400),
                      FlSpot(8, 1650),
                    ],
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: AppConstants.height_18),

          Center(
            child: Text(
              AppConstants.septemberYear,
              style: TextStyle(
                color: ColorTheme.white,
                fontSize: AppConstants.fontSize_13,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),

          SizedBox(height: AppConstants.height_18),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(9, (index) {
                bool selected = index == 1;

                return Container(
                  width: AppConstants.width_32,
                  height: AppConstants.height_32,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected ? ColorTheme.blue : ColorTheme.infocardDark,
                    borderRadius: BorderRadius.circular(
                      AppConstants.borderRadius_3,
                    ),
                  ),
                  child: Text(
                    "0${index + 1}",
                    style: TextStyle(
                      color: ColorTheme.white,
                      fontSize: AppConstants.fontSize_14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(
    BuildContext context, {
    required String title,
    required String value,
    required String subtitle,
    required String imagePath,
    Color? titleColor,
    BoxFit fit = BoxFit.contain,
    required Color color,
    VoidCallback? onTap,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Container(
      padding: EdgeInsets.all(AppConstants.padding_15),
      decoration: BoxDecoration(
        color: ColorTheme.infocard,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius_33),
      ),
      child: Row(
        children: [
          Container(
            width: screenWidth * 0.099,
            height: screenHeight * 0.11,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(
                AppConstants.borderRadius_111,
              ),
            ),
            child: Center(
              child: Image.asset(
                imagePath,
                width: AppConstants.width_18,
                height: AppConstants.height_18,
                fit: fit,
              ),
            ),
          ),

          SizedBox(width: AppConstants.width_16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: titleColor,
                    fontSize: AppConstants.fontSize_15,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    color: ColorTheme.white,
                    fontSize: AppConstants.fontSize_22,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    color: ColorTheme.greyTwo,
                    fontWeight: FontWeight.w400,
                    fontSize: AppConstants.fontSize_14,
                  ),
                ),
              ],
            ),
          ),

          InkWell(
            onTap: onTap,
            child: Container(
              width: screenWidth * 0.19,
              height: screenHeight * 0.09,
              decoration: BoxDecoration(
                color: ColorTheme.infocardDark,
                borderRadius: BorderRadius.circular(
                  AppConstants.borderRadius_17,
                ),
              ),
              child: Icon(Icons.arrow_forward_rounded, color: ColorTheme.white),
            ),
          ),
        ],
      ),
    );
  }
}
