import 'package:esc/src/dashboard_core/admin/controller/admin_pages_controller.dart';
import 'package:esc/src/dashboard_core/student/controller/student_nav_controller.dart';
import 'package:esc/src/dashboard_core/teachers/teacher_dashboard_navigation.dart';
import 'package:esc/src/features/authentication/screens/login/login_screen.dart';
import 'package:esc/src/features/authentication/screens/splash_screen/splash_screen.dart';
import 'package:get/get.dart';


class AppPages {
  static final routes = [
    GetPage(name: '/splash', page: () => SplashScreen()),
    GetPage(name: '/login', page: () => LoginScreen()),
   // GetPage(name: '/signup', page: () => SignupScreen()),
    GetPage(name: '/admin_dashboard', page: () => AdminNavigationScreen()),
    GetPage(name: '/teacher_dashboard', page: () => TeacherDashoardNavigation()),
    GetPage(name: '/student_dashboard', page: () => StudentDashboardScreen()),
  ];
}
