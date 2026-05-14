import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:esc/src/dashboard_core/student/controller/student_navigation_controller.dart';
import 'package:esc/src/dashboard_core/student/screens/attendence_view.dart';
import 'package:esc/src/dashboard_core/student/screens/fees_screen.dart';
import 'package:esc/src/dashboard_core/admin/screens/notice_screen/notice_screen.dart';
import 'package:esc/src/dashboard_core/student/screens/student_dashboard.dart';
import 'package:esc/src/dashboard_core/teachers/screen/travel_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentDashboardScreen extends StatelessWidget {
  StudentDashboardScreen({super.key});

  final navController = Get.put(NavigationController ());

  final List<Widget> screens = [
    StudentDashboard(),
     TravelScreen(),
     StudentAttendanceScreen(),
    StudentFeeScreen(
    studentId:
        FirebaseAuth.instance.currentUser!.uid,
  ),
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
            BottomNavigationBarItem(icon: Icon(Icons.money), label: "Fees"),
            BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Notice"),
          ],
        ),
      ),
    );
  }
}