

import 'package:esc/src/dashboard_core/admin/screens/notice_screen/notice_screen.dart';
import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:esc/src/dashboard_core/teachers/controller/teacher_nav_controller.dart';
import 'package:esc/src/dashboard_core/teachers/take_attendence/take_attendence.dart';
import 'package:esc/src/dashboard_core/teachers/teacher_chat.dart';
import 'package:esc/src/dashboard_core/teachers/teacher_dashboard.dart';
import 'package:esc/src/dashboard_core/teachers/travel_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TeacherDashoardNavigation extends StatelessWidget {
  TeacherDashoardNavigation({super.key});

  final navController = Get.put(TeacherNavController ());

  final List<Widget> screens = [
    TeacherDashboardScreen(),
    const TravelScreen(),
     TeacherAttendanceScreen(),
   const TeacherChat(),
     NoticeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      

      //  BODY SWITCHES HERE
      body: //RefreshIndicator(onRefresh: onRefresh, child: child),
      Obx(() => screens[navController.currentIndex.value]),

      //  BOTTOM NAV
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          selectedItemColor: AppColors.primary,
          unselectedItemColor: Colors.grey,
          currentIndex: navController.currentIndex.value,
          onTap: navController.changeIndex,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Dashboard"),
            BottomNavigationBarItem(icon: Icon(Icons.bus_alert), label: "Travel"),
            BottomNavigationBarItem(icon: Icon(Icons.check), label: "Attendance"),
            BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
            BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Notice"),
          ],
        ),
      ),
    );
  }
}