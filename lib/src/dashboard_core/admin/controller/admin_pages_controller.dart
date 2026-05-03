import 'package:esc/src/dashboard_core/admin/controller/admin_nav_controller.dart';
import 'package:esc/src/dashboard_core/admin/screens/teacher_management/teacher_attendence_screen.dart';
import 'package:esc/src/dashboard_core/admin/screens/admin_dashboard.dart';
import 'package:esc/src/dashboard_core/admin/screens/admin_directory_screen.dart';
import 'package:esc/src/dashboard_core/admin/screens/admin_fees_screen.dart';
import 'package:esc/src/dashboard_core/admin/screens/amin_notice_screen.dart';
import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminNavigationScreen extends StatelessWidget {
  AdminNavigationScreen({super.key});

  final navController = Get.put(AdminNavController(), permanent: true);

  final List<Widget> screens = [
    AdminDashboard(),
    const AdminDirectoryScreen(),
     TeacherAttendenceScreen(),
    const AdminFeesScreen(),
    AdminNoticeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,

      // ✅ KEEP STATE
      body: Obx(() => IndexedStack(
            index: navController.currentIndex.value,
            children: screens,
          )),

      // ✅ BOTTOM NAV
      bottomNavigationBar: Obx(() => BottomNavigationBar(
            currentIndex: navController.currentIndex.value,
            onTap: navController.changeIndex,
            selectedItemColor: AppColors.primary,
            unselectedItemColor: Colors.grey,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Dashboard"),
              BottomNavigationBarItem(icon: Icon(Icons.people), label: "Directory"),
              BottomNavigationBarItem(icon: Icon(Icons.check), label: "Attendance"),
              BottomNavigationBarItem(icon: Icon(Icons.money), label: "Fees"),
              BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Notice"),
            ],
          )),
    );
  }
}