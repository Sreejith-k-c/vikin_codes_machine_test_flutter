import 'package:flutter/material.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/app_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/asset_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/themes/color_constants.dart';
import 'package:vikin_codes_machine_test_flutter/views/dashboard_screen/dashboard_screen.dart';
import 'package:vikin_codes_machine_test_flutter/views/profile_screen/profile_screen.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;

  const CustomBottomNav({super.key, required this.currentIndex});

  void _onTap(BuildContext context, int index) {
    if (index == currentIndex) return;

    if (index == 0) {
    } else if (index == 3) {
    } else {
      return;
    }

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          if (index == 0) {
            return const DashboardScreen();
          } else {
            return const ProfileScreen();
          }
        },
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: ColorTheme.black,
      currentIndex: currentIndex,
      // selectedItemColor: ColorTheme.white,
      // unselectedItemColor: ColorTheme.grey,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      onTap: (index) => _onTap(context, index),
      items: [
        _buildBottomNavItem(
          icon: AssetConstants.homeunselectedIcon,
          selectedIcon: AssetConstants.homeIcon,
          index: 0,
        ),
        _buildBottomNavItem(
          icon: AssetConstants.rootsquareIcon,
          selectedIcon: AssetConstants.rootsquareIcon,
          index: 1,
        ),
        _buildBottomNavItem(
          icon: AssetConstants.notificationIcon,
          selectedIcon: AssetConstants.notificationIcon,
          index: 2,
        ),
        _buildBottomNavItem(
          icon: AssetConstants.profileunselectedIcon,
          selectedIcon: AssetConstants.profileIcon,
          index: 3,
        ),
      ],
    );
  }

  BottomNavigationBarItem _buildBottomNavItem({
    required String icon,
    required String selectedIcon,
    required int index,
  }) {
    final isSelected = currentIndex == index;

    return BottomNavigationBarItem(
      icon: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Image.asset(
            isSelected ? selectedIcon : icon,
            width: AppConstants.width_24,
            height: AppConstants.height_24,
          ),

          if (isSelected)
            Positioned(
              bottom: -8,
              child: Container(
                width: AppConstants.width_4,
                height: AppConstants.height_4,
                decoration: BoxDecoration(
                  color: ColorTheme.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
      label: '',
    );
  }
}
