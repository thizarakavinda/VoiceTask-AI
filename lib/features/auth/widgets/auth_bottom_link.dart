import 'package:flutter/material.dart';
import 'package:voice_task_ai/core/constants/app_colors.dart';

class AuthBottomLink extends StatelessWidget {
  final String questionText;
  final String actionText;
  final VoidCallback onPressed;

  const AuthBottomLink({
    super.key,
    required this.questionText,
    required this.actionText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(questionText),
          TextButton(
            onPressed: onPressed,
            child: Text(
              actionText,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: AppColors.darkPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
