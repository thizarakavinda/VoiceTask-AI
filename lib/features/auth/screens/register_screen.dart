import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:voice_task_ai/core/constants/app_colors.dart';
import 'package:voice_task_ai/core/widgets/custom_text_field.dart';
import 'package:voice_task_ai/core/widgets/google_button.dart';
import 'package:voice_task_ai/core/widgets/primary_button.dart';
import 'package:voice_task_ai/features/auth/widgets/auth_bottom_link.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;
    final screenHeight = size.height;

    // Breakpoints
    final isTablet = screenWidth >= 600;
    final isLargeTablet = screenWidth >= 900;
    final isTiny = screenHeight < 600 && !isTablet;
    final isSmall = screenHeight < 700 && !isTablet;

    // Responsive values
    final horizontalPadding = isLargeTablet
        ? screenWidth * 0.25
        : isTablet
        ? screenWidth * 0.15
        : 20.0;

    final verticalPadding = isTablet
        ? 32.0
        : isTiny
        ? 6.0
        : isSmall
        ? 10.0
        : 20.0;

    final headingFontSize = isLargeTablet
        ? 36.0
        : isTablet
        ? 32.0
        : isTiny
        ? 20.0
        : isSmall
        ? 24.0
        : 30.0;

    final subFontSize = isTablet
        ? 18.0
        : isTiny
        ? 12.0
        : isSmall
        ? 13.0
        : 16.0;

    final sectionGap = isTablet
        ? 32.0
        : isTiny
        ? 8.0
        : isSmall
        ? 14.0
        : 30.0;

    final fieldGap = isTablet
        ? 10.0
        : isTiny
        ? 0.0
        : isSmall
        ? 4.0
        : 0.0;

    final buttonGap = isTablet
        ? 28.0
        : isTiny
        ? 8.0
        : isSmall
        ? 14.0
        : 25.0;

    final appBarFontSize = isTablet
        ? 28.0
        : isTiny
        ? 18.0
        : 25.0;
    final appBarHeight = isTablet
        ? 64.0
        : isTiny
        ? 40.0
        : isSmall
        ? 48.0
        : 56.0;
    final buttonHeight = isTablet ? 56.0 : null;

    return Scaffold(
      backgroundColor: AppColors.white,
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
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalPadding,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: isLargeTablet ? 560.0 : double.infinity,
                minHeight: isTablet
                    ? 0
                    : screenHeight -
                          appBarHeight -
                          MediaQuery.of(context).padding.top -
                          MediaQuery.of(context).padding.bottom,
              ),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Create your account',
                      style: TextStyle(
                        fontSize: headingFontSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      height: isTiny
                          ? 2
                          : isTablet
                          ? 8
                          : 4,
                    ),
                    Text(
                      isTablet
                          ? 'Start managing your tasks with the power of AI'
                          : isTiny
                          ? 'Start managing your tasks with AI'
                          : 'Start managing your tasks\nwith the power of AI',
                      style: TextStyle(
                        fontSize: subFontSize,
                        color: const Color.fromARGB(255, 87, 86, 86),
                      ),
                    ),
                    SizedBox(height: sectionGap),
                    SizedBox(
                      height: buttonHeight,
                      child: GoogleButton(
                        backgroundColor: AppColors.darkBackground,
                        label: 'Sign in with Google',
                        borderRadius: isTablet ? 14 : 12,
                        onPressed: () {},
                      ),
                    ),
                    SizedBox(height: sectionGap),
                    Row(
                      children: [
                        const Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            "or continue with",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: isTablet
                                  ? 15.0
                                  : isTiny
                                  ? 11.0
                                  : 14.0,
                            ),
                          ),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),
                    SizedBox(height: sectionGap),
                    Theme(
                      data: Theme.of(context).copyWith(
                        inputDecorationTheme: Theme.of(context)
                            .inputDecorationTheme
                            .copyWith(
                              isDense: isSmall || isTiny,
                              contentPadding: isTablet
                                  ? const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 16,
                                    )
                                  : (isSmall || isTiny)
                                  ? const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 10,
                                    )
                                  : null,
                            ),
                      ),
                      child: Column(
                        children: [
                          CustomTextField(labelText: 'Name'),
                          if (fieldGap > 0) SizedBox(height: fieldGap),
                          CustomTextField(
                            labelText: 'Email Address',
                            hintText: 'example@company.com',
                          ),
                          if (fieldGap > 0) SizedBox(height: fieldGap),
                          CustomTextField(
                            labelText: 'Password',
                            isPassword: true,
                          ),
                          if (fieldGap > 0) SizedBox(height: fieldGap),
                          CustomTextField(
                            labelText: 'Confirm Password',
                            isPassword: true,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: buttonGap),
                    SizedBox(
                      height: buttonHeight,
                      child: PrimaryButton(
                        label: 'Sign Up',
                        borderRadius: isTablet ? 14 : 12,
                        onPressed: () {},
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.only(top: isTablet ? 40.0 : 20.0),
                      child: AuthBottomLink(
                        questionText: 'Already have an account?',
                        actionText: 'Sign In',
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
