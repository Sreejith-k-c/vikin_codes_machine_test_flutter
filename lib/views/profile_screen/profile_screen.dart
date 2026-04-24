import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/app_config.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/app_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/asset_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/nav_key.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/route_names.dart';
import 'package:vikin_codes_machine_test_flutter/common/themes/color_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/widgets/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:vikin_codes_machine_test_flutter/controller/profile_screen_provider/profile_screen_provider.dart';
import 'package:vikin_codes_machine_test_flutter/core/local_data_helper/local_data_helper.dart';

class ProfileScreen extends StatefulWidget {
  static const String routeName = RouteNames.profileScreen;
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<ProfileScreenProvider>().fetchUserdata();
    });
  }

  @override
  Widget build(BuildContext context) {
    // final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorTheme.black,
      bottomNavigationBar: const CustomBottomNav(currentIndex: 3),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppConstants.padding_15),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(AppConstants.padding_15),
                decoration: BoxDecoration(
                  color: ColorTheme.infocard,
                  borderRadius: BorderRadius.circular(
                    AppConstants.borderRadius_44,
                  ),
                ),
                child: Column(
                  children: [
                    // Consumer<ProfileScreenProvider>(
                    //   builder: (context, provider, child) {
                    //     final profile = provider.profileModel;

                    //     final firstName = profile.data?.firstName ?? "";
                    //     final lastName = profile.data?.lastName ?? "";
                    //     final email = profile.data?.email ?? "";
                    //     final photo = profile.customerData?.photo;

                    //     return Row(
                    //       children: [
                    //         Container(
                    //           width: screenWidth * 0.22,
                    //           height: screenWidth * 0.22,
                    //           decoration: BoxDecoration(
                    //             color: ColorTheme.black,
                    //             borderRadius: BorderRadius.circular(
                    //               AppConstants.borderRadius_30,
                    //             ),
                    //             image: photo != null && photo.isNotEmpty
                    //                 ? DecorationImage(
                    //                     image: NetworkImage(photo),
                    //                     fit: BoxFit.cover,
                    //                   )
                    //                 : null,
                    //           ),
                    //           child: photo == null || photo.isEmpty
                    //               ? Padding(
                    //                   padding: EdgeInsets.all(
                    //                     AppConstants.padding_10,
                    //                   ),
                    //                   child: Image.asset(
                    //                     AssetConstants.profileImage,
                    //                     fit: BoxFit.contain,
                    //                   ),
                    //                 )
                    //               : null,
                    //         ),

                    //         SizedBox(width: AppConstants.width_16),

                    //         Expanded(
                    //           child: Column(
                    //             crossAxisAlignment: CrossAxisAlignment.start,
                    //             children: [
                    //               Text(
                    //                 "$firstName $lastName",
                    //                 style: GoogleFonts.poppins(
                    //                   color: ColorTheme.white,
                    //                   fontSize: AppConstants.fontSize_20,
                    //                   fontWeight: FontWeight.w500,
                    //                 ),
                    //               ),
                    //               SizedBox(height: AppConstants.height_4),
                    //               Text(
                    //                 email,
                    //                 style: GoogleFonts.poppins(
                    //                   color: ColorTheme.containerColorThree,
                    //                   fontSize: AppConstants.fontSize_14,
                    //                   fontWeight: FontWeight.w400,
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //         ),

                    //         Image.asset(
                    //           AssetConstants.editIcon,
                    //           height: AppConstants.height_24,
                    //           width: AppConstants.width_24,
                    //         ),
                    //       ],
                    //     );
                    //   },
                    // ),
                    Consumer<ProfileScreenProvider>(
                      builder: (context, provider, child) {
                        /// Show loading placeholder before data is fetched
                        if (provider.profileModel.data == null &&
                            provider.profileModel.customerData == null) {
                          return Row(
                            children: [
                              Container(
                                width: screenWidth * 0.22,
                                height: screenWidth * 0.22,
                                decoration: BoxDecoration(
                                  color: ColorTheme.black,
                                  borderRadius: BorderRadius.circular(
                                    AppConstants.borderRadius_30,
                                  ),
                                ),
                              ),

                              SizedBox(width: AppConstants.width_16),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: AppConstants.height_20,
                                      width: AppConstants.width_140,
                                      decoration: BoxDecoration(
                                        color: ColorTheme.black,
                                        borderRadius: BorderRadius.circular(
                                          AppConstants.borderRadius_10,
                                        ),
                                      ),
                                    ),

                                    SizedBox(height: AppConstants.height_8),

                                    Container(
                                      height: AppConstants.height_18,
                                      width: AppConstants.width_180,
                                      decoration: BoxDecoration(
                                        color: ColorTheme.black,
                                        borderRadius: BorderRadius.circular(
                                          AppConstants.borderRadius_10,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Container(
                                height: AppConstants.height_24,
                                width: AppConstants.width_24,
                                decoration: BoxDecoration(
                                  color: ColorTheme.black,
                                  borderRadius: BorderRadius.circular(
                                    AppConstants.borderRadius_8,
                                  ),
                                ),
                              ),
                            ],
                          );
                        }

                        final profile = provider.profileModel;

                        final firstName = profile.data?.firstName ?? "";
                        final lastName = profile.data?.lastName ?? "";
                        final email = profile.data?.email ?? "";
                        final photo = profile.customerData?.photo;

                        return Row(
                          children: [
                            Container(
                              width: screenWidth * 0.22,
                              height: screenWidth * 0.22,
                              decoration: BoxDecoration(
                                color: ColorTheme.black,
                                borderRadius: BorderRadius.circular(
                                  AppConstants.borderRadius_30,
                                ),
                                image: photo != null && photo.isNotEmpty
                                    ? DecorationImage(
                                        image: NetworkImage(photo),
                                        fit: BoxFit.cover,
                                      )
                                    : null,
                              ),
                              child: photo == null || photo.isEmpty
                                  ? Padding(
                                      padding: EdgeInsets.all(
                                        AppConstants.padding_10,
                                      ),
                                      child: Image.asset(
                                        AssetConstants.profileImage,
                                        fit: BoxFit.contain,
                                      ),
                                    )
                                  : null,
                            ),

                            SizedBox(width: AppConstants.width_16),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "$firstName $lastName",
                                    style: GoogleFonts.poppins(
                                      color: ColorTheme.white,
                                      fontSize: AppConstants.fontSize_20,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: AppConstants.height_4),
                                  Text(
                                    email,
                                    style: GoogleFonts.poppins(
                                      color: ColorTheme.containerColorThree,
                                      fontSize: AppConstants.fontSize_14,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Image.asset(
                              AssetConstants.editIcon,
                              height: AppConstants.height_24,
                              width: AppConstants.width_24,
                            ),
                          ],
                        );
                      },
                    ),

                    SizedBox(height: AppConstants.height_20),

                    Row(
                      children: [
                        Expanded(
                          child: _statCard(
                            title: AppConstants.ratingValue,
                            subtitle: AppConstants.ridesCount,
                            bottomText: AppConstants.rides,
                            imagePath: AssetConstants.starIcon,
                            suffixIconPath: AssetConstants.starIcon,
                            color: ColorTheme.containerColorThree,
                          ),
                        ),
                        SizedBox(width: screenWidth * 0.04),
                        Expanded(
                          child: _statCard(
                            title: AppConstants.kyc,
                            bottomText: AppConstants.verified,
                            imagePath: AssetConstants.shieldIcon,
                            suffixIconPath: AssetConstants.kycIcon,
                            color: ColorTheme.infocardTwo,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: AppConstants.height_18),

                    GestureDetector(
                      onTap: () async {
                        final shouldLogout = await showDialog<bool>(
                          context: context,
                          barrierColor: ColorTheme.black.withOpacity(0.7),
                          builder: (context) {
                            return Dialog(
                              backgroundColor: ColorTheme.transparent,
                              elevation: 0,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(24),
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(
                                    sigmaX: 20,
                                    sigmaY: 20,
                                  ),
                                  child: Container(
                                    padding: EdgeInsets.all(
                                      AppConstants.padding_20,
                                    ),
                                    decoration: BoxDecoration(
                                      color: ColorTheme.textfieldBlue
                                          .withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(
                                        AppConstants.borderRadius_20,
                                      ),
                                      border: Border.all(
                                        color: ColorTheme.textfieldoutlineBlue
                                            .withOpacity(0.2),
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          AppConstants.logout,
                                          style: GoogleFonts.poppins(
                                            color: ColorTheme.white,
                                            fontSize: AppConstants.fontSize_18,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),

                                        SizedBox(
                                          height: AppConstants.height_14,
                                        ),

                                        Text(
                                          AppConstants
                                              .areyousureyouwanttoLogout,
                                          style: GoogleFonts.poppins(
                                            color: ColorTheme.white,
                                            fontSize: AppConstants.fontSize_14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),

                                        SizedBox(
                                          height: AppConstants.height_20,
                                        ),

                                        Row(
                                          children: [
                                            Expanded(
                                              child: TextButton(
                                                onPressed: () {
                                                  Navigator.pop(context, false);
                                                },
                                                style: TextButton.styleFrom(
                                                  padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        AppConstants.padding_15,
                                                  ),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          AppConstants
                                                              .borderRadius_14,
                                                        ),
                                                    side: BorderSide(
                                                      color: ColorTheme
                                                          .textfieldoutlineBlue
                                                          .withOpacity(0.3),
                                                    ),
                                                  ),
                                                ),
                                                child: Text(
                                                  AppConstants.no,
                                                  style: GoogleFonts.poppins(
                                                    color: ColorTheme.white,
                                                    fontSize: AppConstants
                                                        .fontSize_14,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ),

                                            SizedBox(
                                              width: AppConstants.width_12,
                                            ),

                                            Expanded(
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  Navigator.pop(context, true);
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: ColorTheme
                                                      .white
                                                      .withOpacity(0.1),
                                                  elevation: 0,
                                                  padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        AppConstants.padding_15,
                                                  ),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          14,
                                                        ),
                                                  ),
                                                ),
                                                child: Text(
                                                  AppConstants.yes,
                                                  style: GoogleFonts.poppins(
                                                    color: ColorTheme.white,
                                                    fontSize: AppConstants
                                                        .fontSize_14,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        );

                        if (shouldLogout == true) {
                          await LocalDataHelper.remove(AppConfig.accessToken);
                          await LocalDataHelper.remove(AppConfig.userId);

                          navigatorKey.currentState?.pushNamedAndRemoveUntil(
                            RouteNames.loginScreen,
                            (route) => false,
                          );
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          vertical: AppConstants.padding_15,
                        ),
                        decoration: BoxDecoration(
                          color: ColorTheme.black,
                          borderRadius: BorderRadius.circular(
                            AppConstants.borderRadius_174,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              AssetConstants.logoutIcon,
                              height: AppConstants.height_24,
                              width: AppConstants.width_24,
                            ),
                            SizedBox(width: AppConstants.width_10),
                            Text(
                              AppConstants.logout,
                              style: GoogleFonts.poppins(
                                color: ColorTheme.redshadeTwo,
                                fontSize: AppConstants.fontSize_15,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: AppConstants.height_20),

              /// MENU LIST
              Expanded(
                child: ListView(
                  children: [
                    _menuItem(
                      imagePath: AssetConstants.helpIcon,
                      title: AppConstants.help,
                    ),
                    _menuItem(
                      imagePath: AssetConstants.faqIcon,
                      title: AppConstants.faq,
                    ),
                    _menuItem(
                      imagePath: AssetConstants.invitefriendsIcon,
                      title: AppConstants.inviteFriends,
                    ),
                    _menuItem(
                      imagePath: AssetConstants.termsofserviceIcon,
                      title: AppConstants.termsofService,
                    ),
                    _menuItem(
                      imagePath: AssetConstants.privacypolicyIcon,
                      title: AppConstants.privacyPolicy,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard({
    required String title,
    String? subtitle,
    required String imagePath,
    String? suffixIconPath,
    BoxFit fit = BoxFit.contain,
    String? bottomText,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(AppConstants.padding_12),
      decoration: BoxDecoration(
        color: ColorTheme.black,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius_30),
      ),
      child: Row(
        children: [
          Container(
            width: AppConstants.width_38,
            height: AppConstants.height_78,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(
                AppConstants.borderRadius_111,
              ),
            ),
            child: Center(
              child: Image.asset(
                imagePath,
                width: AppConstants.height_18,
                height: AppConstants.height_18,
                fit: fit,
              ),
            ),
          ),
          SizedBox(width: AppConstants.width_10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      color: ColorTheme.white,
                      fontSize: AppConstants.fontSize_18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  if (suffixIconPath != null)
                    Image.asset(
                      suffixIconPath,
                      height: AppConstants.height_10,
                      width: AppConstants.width_10,
                    ),
                ],
              ),
              if (subtitle != null) ...[
                SizedBox(height: AppConstants.height_2),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    color: ColorTheme.greyTwo,
                    fontSize: AppConstants.fontSize_14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
              if (bottomText != null) ...[
                SizedBox(height: AppConstants.height_4),
                Text(
                  bottomText,
                  style: GoogleFonts.poppins(
                    color: color,
                    fontSize: AppConstants.fontSize_14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _menuItem({
    required String imagePath,
    required String title,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Image.asset(
        imagePath,
        width: AppConstants.width_24,
        height: AppConstants.height_24,
        fit: BoxFit.contain,
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          color: ColorTheme.white,
          fontSize: AppConstants.fontSize_15,
          fontWeight: FontWeight.w400,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: AppConstants.size_14,
        color: ColorTheme.white,
      ),

      onTap: onTap,
    );
  }
}
