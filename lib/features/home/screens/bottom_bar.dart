import 'package:flutter/material.dart';
import 'package:voice_task_ai/core/constants/app_colors.dart';
import 'package:voice_task_ai/features/home/screens/main_home.dart';
import 'package:voice_task_ai/features/profile/screens/profile_screen.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int currentIndex = 0;
  final List<Widget> pages = [MainHome(), ProfileScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,

        selectedItemColor: AppColors.darkPrimary,
        unselectedItemColor: AppColors.grey,
        iconSize: MediaQuery.of(context).size.height * 0.03,
        backgroundColor: AppColors.bottomNavBackground,
        currentIndex: currentIndex,

        selectedLabelStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),

        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      body: pages[currentIndex],
    );
  }
}
