import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:voice_task_ai/core/constants/app_assets.dart';
import 'package:voice_task_ai/core/constants/app_colors.dart';
import 'package:voice_task_ai/routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () async {
      if (!mounted) return;
      await Navigator.pushReplacementNamed(context, AppRoutes.onBoard);
    });
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;

    final bool isTablet = screenWidth >= 600;
    final bool isDesktop = screenWidth >= 1024;

    final double animationSize = isDesktop
        ? screenWidth * 0.25
        : isTablet
        ? screenWidth * 0.35
        : screenWidth * 0.55;

    final double fontSize = isDesktop
        ? 42
        : isTablet
        ? 36
        : 28;

    final double spacing = isDesktop
        ? screenHeight * 0.04
        : isTablet
        ? screenHeight * 0.03
        : screenHeight * 0.02;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: animationSize,
                height: animationSize,
                child: Lottie.asset(
                  AppAssets.splashAnimation,
                  fit: BoxFit.contain,
                ),
              ),

              SizedBox(height: spacing),

              Text(
                'VoiceTask AI',
                style: GoogleFonts.aBeeZee(
                  fontWeight: FontWeight.w600,
                  fontSize: fontSize,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
