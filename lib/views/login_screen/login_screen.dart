import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/app_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/asset_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/route_names.dart';
import 'package:vikin_codes_machine_test_flutter/common/themes/color_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/widgets/custom_button/custom_button.dart';
import 'package:vikin_codes_machine_test_flutter/controller/login_screen_provider/login_screen_provider.dart';

class LoginScreen extends StatefulWidget {
  static const String routeName = RouteNames.loginScreen;

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _obscurePassword = true;
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();

    _usernameController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: ColorTheme.black,
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Stack(
                  children: [
                    Positioned(
                      top: 20 + (_controller.value * 40),
                      left: -100 + (_controller.value * 30),
                      child: _buildGlow(ColorTheme.gradientYellow),
                    ),

                    Positioned(
                      top: 250 - (_controller.value * 60),
                      right: -100 + (_controller.value * 20),
                      child: _buildGlow(ColorTheme.gradientBlue),
                    ),

                    Positioned(
                      bottom: -40 + (_controller.value * 50),
                      left: -100 + (_controller.value * 25),
                      child: _buildGlow(ColorTheme.gradientPurple),
                    ),
                  ],
                );
              },
            ),

            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 120, sigmaY: 120),
              child: Container(color: ColorTheme.transparent),
            ),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppConstants.padding_20,
                ),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            AssetConstants.languageIcon,
                            height: AppConstants.height_24,
                            width: AppConstants.width_20,
                          ),
                          SizedBox(width: AppConstants.width_6),
                          Text(
                            AppConstants.english,
                            style: GoogleFonts.poppins(
                              color: ColorTheme.white,
                              fontSize: AppConstants.fontSize_14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            AppConstants.login,
                            style: GoogleFonts.poppins(
                              color: ColorTheme.white,
                              fontSize: AppConstants.fontSize_21,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          SizedBox(height: AppConstants.height_8),

                          Text(
                            AppConstants.loginToYourViknAccount,
                            style: GoogleFonts.poppins(
                              color: ColorTheme.grey,
                              fontSize: AppConstants.fontSize_15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          SizedBox(height: AppConstants.height_30),

                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: ColorTheme.textfieldBlue,
                              borderRadius: BorderRadius.circular(
                                AppConstants.borderRadius_11,
                              ),
                              border: Border.all(
                                color: ColorTheme.textfieldoutlineBlue,
                                width: AppConstants.width_1,
                              ),
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: AppConstants.padding_15,
                                    vertical: AppConstants.padding_10,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        AssetConstants.userIcon,
                                        height: AppConstants.height_24,
                                        width: AppConstants.width_24,
                                      ),
                                      const SizedBox(width: 14),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              AppConstants.username,
                                              style: GoogleFonts.poppins(
                                                color: ColorTheme.greySix,
                                                fontSize:
                                                    AppConstants.fontSize_14,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            SizedBox(
                                              height: AppConstants.height_2,
                                            ),
                                            TextField(
                                              controller: _usernameController,
                                              style: GoogleFonts.poppins(
                                                color: ColorTheme.white,
                                                fontSize:
                                                    AppConstants.fontSize_15,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              decoration: InputDecoration(
                                                isDense: true,
                                                contentPadding: EdgeInsets.zero,
                                                hintText: "",
                                                hintStyle: GoogleFonts.poppins(
                                                  color: ColorTheme.white,

                                                  fontSize:
                                                      AppConstants.fontSize_15,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                border: InputBorder.none,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                Container(
                                  height: AppConstants.height_1,
                                  color: ColorTheme.blueLine,
                                ),

                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: AppConstants.padding_15,
                                    vertical: AppConstants.padding_10,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        AssetConstants.passwordIcon,
                                        height: AppConstants.height_24,
                                        width: AppConstants.width_24,
                                      ),
                                      SizedBox(width: AppConstants.width_14),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              AppConstants.password,
                                              style: GoogleFonts.poppins(
                                                color: ColorTheme.greySix,
                                                fontSize:
                                                    AppConstants.fontSize_14,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            SizedBox(
                                              height: AppConstants.height_2,
                                            ),

                                            TextField(
                                              controller: _passwordController,
                                              obscureText: _obscurePassword,
                                              style: GoogleFonts.poppins(
                                                color: ColorTheme.white,
                                                fontSize:
                                                    AppConstants.fontSize_15,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              decoration: InputDecoration(
                                                isDense: true,
                                                contentPadding: EdgeInsets.zero,
                                                hintText: "",
                                                hintStyle: GoogleFonts.poppins(
                                                  color: ColorTheme.white,
                                                  fontSize:
                                                      AppConstants.fontSize_15,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                border: InputBorder.none,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            _obscurePassword =
                                                !_obscurePassword;
                                          });
                                        },
                                        child: Icon(
                                          _obscurePassword
                                              ? Icons.visibility_off_outlined
                                              : Icons.visibility_outlined,
                                          color: ColorTheme.textBlue,
                                          size: AppConstants.size_20,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: AppConstants.height_20),

                          Text(
                            AppConstants.forgottenPassword,
                            style: GoogleFonts.poppins(
                              color: ColorTheme.textBlue,
                              fontSize: AppConstants.fontSize_16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          SizedBox(height: AppConstants.height_30),

                          Consumer<LoginScreenProvider>(
                            builder: (context, loginProvider, child) {
                              return CustomButton(
                                text: AppConstants.signIn,
                                loadingText: AppConstants.signingIn,
                                width: screenWidth * 0.4,
                                height: screenHeight * 0.06,
                                borderRadius: AppConstants.borderRadius_120,
                                fontSize: AppConstants.fontSize_16,
                                fontWeight: FontWeight.w400,
                                gradientColors: [
                                  ColorTheme.buttonBlue,
                                  ColorTheme.buttonBlue,
                                ],
                                icon: Icon(
                                  Icons.arrow_forward,
                                  color: ColorTheme.white,
                                ),
                                isLoading: loginProvider.isLoading,
                                onPressed: () {
                                  Provider.of<LoginScreenProvider>(
                                    context,
                                    listen: false,
                                  ).onLogin(
                                    _usernameController.text,
                                    _passwordController.text,
                                    true,
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                    /// Bottom
                    Column(
                      children: [
                        Text(
                          AppConstants.donthaveanAccount,
                          style: GoogleFonts.poppins(
                            color: ColorTheme.white,
                            fontSize: AppConstants.fontSize_15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: AppConstants.height_4),
                        Text(
                          AppConstants.signupNow,
                          style: GoogleFonts.poppins(
                            color: ColorTheme.textBlue,
                            fontSize: AppConstants.fontSize_16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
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

  Widget _buildGlow(Color color) {
    return Container(
      width: AppConstants.width_400,
      height: AppConstants.height_400,
      decoration: BoxDecoration(
        gradient: RadialGradient(
          colors: [color.withOpacity(0.5), ColorTheme.transparent],
        ),
      ),
    );
  }
}
