import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:voice_task_ai/core/constants/app_assets.dart';
import 'package:voice_task_ai/core/constants/app_colors.dart';
import 'package:voice_task_ai/core/widgets/primary_button.dart';
import 'package:voice_task_ai/routes/app_routes.dart';

class OnboardScreen extends StatefulWidget {
  const OnboardScreen({super.key});

  @override
  State<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends State<OnboardScreen> {
  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;

    final bool isTablet = screenWidth >= 600;
    final bool isDesktop = screenWidth >= 1024;

    final double horizontalPadding = isDesktop
        ? screenWidth * 0.20
        : isTablet
        ? screenWidth * 0.10
        : screenWidth * 0.05;

    final double verticalPadding = screenHeight * 0.02;

    final double animationHeight = isDesktop
        ? screenHeight * 0.45
        : isTablet
        ? screenHeight * 0.42
        : screenHeight * 0.40;

    final double titleFontSize = isDesktop
        ? 40
        : isTablet
        ? 34
        : 28;

    final double subtitleFontSize = isDesktop
        ? 20
        : isTablet
        ? 18
        : 16;

    final double gapBetweenTexts = screenHeight * 0.018;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Lottie.asset(
                AppAssets.onBoardAnimation,
                width: double.infinity,
                height: animationHeight,
                fit: BoxFit.contain,
              ),

              Column(
                children: [
                  Text(
                    'Stay Productive\nwithout typing',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: titleFontSize,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: gapBetweenTexts),
                  Text(
                    'Capture thoughts at the speed\nof speech with our advance AI\ntask engine',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: subtitleFontSize,
                      fontWeight: FontWeight.w500,
                      color: const Color.fromARGB(255, 87, 86, 86),
                    ),
                  ),
                ],
              ),

              PrimaryButton(
                label: 'Get Started',
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.login);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
