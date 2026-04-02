import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:voice_task_ai/core/constants/app_colors.dart';
import 'package:voice_task_ai/core/widgets/custom_text_field.dart';
import 'package:voice_task_ai/core/widgets/google_button.dart';
import 'package:voice_task_ai/core/widgets/primary_button.dart';
import 'package:voice_task_ai/features/auth/widgets/auth_bottom_link.dart';
import 'package:voice_task_ai/routes/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final isTablet = screenWidth >= 600;
    final isLargeTablet = screenWidth >= 900;

    final horizontalPadding = isLargeTablet
        ? screenWidth * 0.25
        : isTablet
        ? screenWidth * 0.15
        : 20.0;

    final appBarFontSize = isLargeTablet
        ? 30.0
        : isTablet
        ? 28.0
        : 25.0;
    final appBarHeight = isTablet ? 64.0 : 56.0;

    return Scaffold(
      backgroundColor: AppColors.white,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        centerTitle: true,
        automaticallyImplyLeading: false,
        toolbarHeight: appBarHeight,
        title: Text(
          'VoiceTask AI',
          style: GoogleFonts.aBeeZee(
            fontWeight: FontWeight.bold,
            fontSize: appBarFontSize,
            color: AppColors.darkPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isLargeTablet ? 560.0 : double.infinity,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final h = constraints.maxHeight;

                // All spacing is proportional to available height — no fixed gaps
                final topGap = h * 0.030;
                final sectionGap = h * 0.048;
                final fieldGap = h * 0.010;
                final buttonTopGap = h * 0.038;
                final bottomPad = h * 0.020;

                final headingFontSize = isLargeTablet
                    ? 36.0
                    : isTablet
                    ? 32.0
                    : (h < 600
                          ? 21.0
                          : h < 700
                          ? 25.0
                          : 30.0);

                final subFontSize = isTablet
                    ? 17.0
                    : (h < 600
                          ? 12.0
                          : h < 700
                          ? 14.0
                          : 16.0);

                final fieldVerticalPadding = isTablet
                    ? 16.0
                    : h < 600
                    ? 9.0
                    : h < 700
                    ? 11.0
                    : 14.0;

                final isDense = !isTablet && h < 700;

                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: topGap),

                      // ── Heading ──────────────────────────────────────────
                      Text(
                        'Welcome back',
                        style: TextStyle(
                          fontSize: headingFontSize,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: h * 0.006),
                      Text(
                        'Continue managing your tasks effortlessly',
                        style: TextStyle(
                          fontSize: subFontSize,
                          color: const Color.fromARGB(255, 87, 86, 86),
                        ),
                      ),

                      SizedBox(height: sectionGap),

                      // ── Google button ─────────────────────────────────────
                      GoogleButton(
                        backgroundColor: AppColors.darkBackground,
                        label: 'Sign in with Google',
                        borderRadius: isTablet ? 14 : 12,
                        onPressed: () {},
                      ),

                      SizedBox(height: sectionGap),

                      // ── Divider ───────────────────────────────────────────
                      Row(
                        children: [
                          const Expanded(child: Divider()),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              'or continue with',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: isTablet ? 15.0 : 14.0,
                              ),
                            ),
                          ),
                          const Expanded(child: Divider()),
                        ],
                      ),

                      SizedBox(height: sectionGap),

                      // ── Fields ────────────────────────────────────────────
                      Theme(
                        data: Theme.of(context).copyWith(
                          inputDecorationTheme: Theme.of(context)
                              .inputDecorationTheme
                              .copyWith(
                                isDense: isDense,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: fieldVerticalPadding,
                                ),
                              ),
                        ),
                        child: Column(
                          children: [
                            CustomTextField(
                              labelText: 'Email Address',
                              hintText: 'example@company.com',
                            ),
                            SizedBox(height: fieldGap),
                            CustomTextField(
                              labelText: 'Password',
                              isPassword: true,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: buttonTopGap),

                      // ── Sign In button ────────────────────────────────────
                      PrimaryButton(
                        label: 'Sign In',
                        borderRadius: isTablet ? 14 : 12,
                        onPressed: () {
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.bottomBar,
                          );
                        },
                      ),

                      // ── Flexible gap fills remaining space ────────────────
                      const Expanded(child: SizedBox()),

                      // ── Bottom link ───────────────────────────────────────
                      AuthBottomLink(
                        questionText: "Don't have an account?",
                        actionText: 'Sign Up',
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.register);
                        },
                      ),
                      SizedBox(height: bottomPad),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
