import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:voice_task_ai/core/constants/app_colors.dart';

class TopAppBar extends StatelessWidget {
  const TopAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.record_voice_over_sharp),
        SizedBox(width: 10),
        Text(
          'VoiceTask AI',
          style: GoogleFonts.aBeeZee(
            fontWeight: FontWeight.w600,
            color: AppColors.darkPrimary,
          ),
        ),
        Spacer(),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.notifications, color: AppColors.darkSurface),
        ),
      ],
    );
  }
}
