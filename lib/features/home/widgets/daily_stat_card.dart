import 'package:flutter/material.dart';
import 'package:voice_task_ai/core/constants/app_colors.dart';

class DailyStatCard extends StatelessWidget {
  const DailyStatCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 150,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.task_alt_sharp, size: 25, color: AppColors.green),
              SizedBox(width: 5),
              Text(
                'AI INSIGHT',
                style: TextStyle(
                  color: AppColors.darkPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          SizedBox(height: 15),

          Text.rich(
            TextSpan(
              text: 'Your have',
              style: TextStyle(
                color: AppColors.darkBackground,
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),

              children: [
                TextSpan(
                  text: ' 5 tasks ',
                  style: TextStyle(
                    color: AppColors.darkPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                TextSpan(
                  text: 'today.',
                  style: TextStyle(
                    color: AppColors.darkBackground,
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          Text(
            '2 are high priority.',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: AppColors.red,
              fontSize: 22,
            ),
          ),
        ],
      ),
    );
  }
}
