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
    final screenHeight = MediaQuery.of(context).size.height;

    final isSmall = screenHeight < 700;
    final isTiny = screenHeight < 600;

    final verticalPadding = isTiny
        ? 8.0
        : isSmall
        ? 12.0
        : 20.0;
    final headingFontSize = isTiny
        ? 22.0
        : isSmall
        ? 26.0
        : 30.0;
    final subFontSize = isTiny
        ? 13.0
        : isSmall
        ? 14.0
        : 16.0;
    final sectionGap = isTiny
        ? 12.0
        : isSmall
        ? 18.0
        : 30.0;
    final fieldGap = isTiny
        ? 6.0
        : isSmall
        ? 10.0
        : 0.0;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        centerTitle: true,
        automaticallyImplyLeading: false,
        toolbarHeight: isTiny ? 44 : 56,
        title: Text(
          'VoiceTask AI',
          style: GoogleFonts.aBeeZee(
            fontWeight: FontWeight.bold,
            fontSize: isTiny ? 20 : 25,
            color: AppColors.darkPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20,
            vertical: verticalPadding,
          ),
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
              SizedBox(height: isTiny ? 2 : 5),
              Text(
                isTiny
                    ? 'Start managing your tasks with AI'
                    : 'Start managing your tasks\nwith the power of AI',
                style: TextStyle(
                  fontSize: subFontSize,
                  color: const Color.fromARGB(255, 87, 86, 86),
                ),
              ),
              SizedBox(height: sectionGap),
              GoogleButton(
                backgroundColor: AppColors.darkBackground,
                label: 'Sign in with Google',
                borderRadius: 12,
                onPressed: () {},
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
                        fontSize: isTiny ? 12 : 14,
                      ),
                    ),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
              SizedBox(height: sectionGap),
              CustomTextField(labelText: 'Name'),
              if (fieldGap > 0) SizedBox(height: fieldGap),
              CustomTextField(
                labelText: 'Email Address',
                hintText: 'example@company.com',
              ),
              if (fieldGap > 0) SizedBox(height: fieldGap),
              CustomTextField(labelText: 'Password', isPassword: true),
              if (fieldGap > 0) SizedBox(height: fieldGap),
              CustomTextField(labelText: 'Confirm Password', isPassword: true),
              SizedBox(
                height: isTiny
                    ? 12
                    : isSmall
                    ? 18
                    : 25,
              ),
              PrimaryButton(
                label: 'Sign Up',
                borderRadius: 12,
                onPressed: () {},
              ),
              const Spacer(),
              AuthBottomLink(
                questionText: 'Already have an account?',
                actionText: 'Sign In',
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
