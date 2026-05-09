import 'package:esc/src/dashboard_core/admin/screens/notice_screen/notice_screen.dart';
import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:esc/src/dashboard_core/teachers/controller/teacher_nav_controller.dart';
import 'package:esc/src/dashboard_core/teachers/screen/take_attendence/take_attendence.dart';
import 'package:esc/src/dashboard_core/teachers/screen/teacher_chat.dart';
import 'package:esc/src/dashboard_core/teachers/screen/teacher_dashboard.dart';
import 'package:esc/src/dashboard_core/teachers/screen/travel_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TeacherDashoardNavigation extends StatelessWidget {
  TeacherDashoardNavigation({super.key});

  final navController = Get.put(TeacherNavController());

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: AppColors.surface,

      /// ================= BODY =================
      body: Obx(
        () => _getScreen(navController.currentIndex.value, user),
      ),

      /// ================= BOTTOM NAV =================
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

  /// ================= SCREEN ROUTER =================
  Widget _getScreen(int index, User? user) {
    switch (index) {
      case 0:
        return TeacherDashboardScreen();

      case 1:
        return const TravelScreen();

      case 2:
        return TeacherAttendanceScreen();

      case 3:
        return TeacherChatScreen(
          teacherId: user?.uid ?? "",
        );

      case 4:
        return NoticeScreen();

      default:
        return TeacherDashboardScreen();
    }
  }
}