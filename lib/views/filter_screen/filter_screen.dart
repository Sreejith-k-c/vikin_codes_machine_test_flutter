import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/app_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/asset_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/nav_key.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/route_names.dart';
import 'package:vikin_codes_machine_test_flutter/common/themes/color_constants.dart';

class FilterScreen extends StatefulWidget {
  static const String routeName = RouteNames.filterScreen;
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String selectedStatus = AppConstants.pending;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorTheme.black,
      appBar: AppBar(
        backgroundColor: ColorTheme.black,
        elevation: 0,
        leading: InkWell(
          onTap: Navigator.of(context).pop,
          child: Icon(Icons.arrow_back_rounded, color: ColorTheme.white),
        ),
        title: Text(
          AppConstants.filters,
          style: GoogleFonts.poppins(
            color: ColorTheme.white,
            fontSize: AppConstants.fontSize_16,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: AppConstants.padding_15),
            child: Row(
              children: [
                Image(
                  image: AssetImage(AssetConstants.eyeIcon),
                  width: AppConstants.width_24,
                  height: AppConstants.height_24,
                ),
                SizedBox(width: AppConstants.width_20),
                GestureDetector(
                  onTap: () {
                    navigatorKey.currentState?.pop();
                  },
                  child: Text(
                    AppConstants.filter,
                    style: GoogleFonts.poppins(
                      color: ColorTheme.textBlue,
                      fontSize: AppConstants.fontSize_14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(color: ColorTheme.blueLine, thickness: 1),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppConstants.padding_15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: AppConstants.height_10),

                Center(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppConstants.padding_15,
                      vertical: AppConstants.padding_10,
                    ),
                    decoration: BoxDecoration(
                      color: ColorTheme.textfieldBlue,
                      borderRadius: BorderRadius.circular(
                        AppConstants.borderRadius_41,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          AppConstants.thisMonth,
                          style: GoogleFonts.poppins(
                            color: ColorTheme.white,
                            fontSize: AppConstants.fontSize_15,
                          ),
                        ),
                        SizedBox(width: AppConstants.width_6),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: ColorTheme.white,
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: AppConstants.height_20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    _DateChip(AppConstants.dateDetails),
                    _DateChip(AppConstants.dateDetails),
                  ],
                ),

                SizedBox(height: AppConstants.height_20),
              ],
            ),
          ),

          Divider(color: ColorTheme.blueLine, thickness: 1),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppConstants.padding_15),
            child: Column(
              children: [
                SizedBox(height: AppConstants.height_20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _statusChip(AppConstants.pending, context),
                    _statusChip(AppConstants.invoiced, context),
                    _statusChip(AppConstants.cancelled, context),
                  ],
                ),

                SizedBox(height: AppConstants.height_20),

                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: AppConstants.padding_15,
                    vertical: AppConstants.padding_15,
                  ),
                  decoration: BoxDecoration(
                    color: ColorTheme.textfieldBlue,
                    borderRadius: BorderRadius.circular(
                      AppConstants.borderRadius_8,
                    ),
                    border: Border.all(color: ColorTheme.textfieldoutlineBlue),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppConstants.customer,
                        style: GoogleFonts.poppins(color: ColorTheme.greyEight),
                      ),
                      Icon(Icons.keyboard_arrow_down, color: ColorTheme.white),
                    ],
                  ),
                ),

                SizedBox(height: AppConstants.height_20),
                _fadeDivider(),
                SizedBox(height: AppConstants.height_20),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppConstants.padding_15,
                      vertical: AppConstants.padding_8,
                    ),
                    decoration: BoxDecoration(
                      color: ColorTheme.bluefilterBox,
                      borderRadius: BorderRadius.circular(
                        AppConstants.borderRadius_41,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,

                      children: [
                        Text(
                          "savad farooque",
                          style: GoogleFonts.poppins(color: ColorTheme.white),
                        ),
                        SizedBox(width: AppConstants.width_8),
                        Icon(Icons.close, color: ColorTheme.blueFilter),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusChip(String label, BuildContext context) {
    final bool isSelected = selectedStatus == label;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedStatus = label;
        });
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.29,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(
          horizontal: AppConstants.padding_10,
          vertical: AppConstants.padding_10,
        ),
        decoration: BoxDecoration(
          color: isSelected ? ColorTheme.blueFilter : ColorTheme.bluefilterBox,
          borderRadius: BorderRadius.circular(AppConstants.borderRadius_24),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            color: ColorTheme.white,
            fontSize: AppConstants.fontSize_15,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _fadeDivider() {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [ColorTheme.transparent, ColorTheme.blueLine, ColorTheme.transparent],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
    );
  }
}

class _DateChip extends StatelessWidget {
  final String date;

  const _DateChip(this.date);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppConstants.padding_15,
        vertical: AppConstants.padding_8,
      ),
      decoration: BoxDecoration(
        color: ColorTheme.bluefilterBox,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius_24),
      ),
      child: Row(
        children: [
          Image.asset(
            AssetConstants.calanderIcon,
            height: AppConstants.height_24,
            width: AppConstants.width_24,
          ),
          SizedBox(width: AppConstants.width_8),
          Text(
            date,
            style: GoogleFonts.poppins(
              color: ColorTheme.white,
              fontSize: AppConstants.fontSize_15,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
