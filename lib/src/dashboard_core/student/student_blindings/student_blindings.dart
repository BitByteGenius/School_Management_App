import 'package:esc/src/dashboard_core/student/controller/student_attendence_controller.dart';
import 'package:esc/src/dashboard_core/student/controller/student_dashboard_controller.dart';
import 'package:esc/src/dashboard_core/teachers/controller/home_works_controllers/homework_file_pick_controller.dart';
import 'package:get/get.dart';

class StudentBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentDashboardController>(
      () => StudentDashboardController(),
      fenix: true,
    );

    Get.lazyPut<StudentAttendanceController>(
      () => StudentAttendanceController(),
      fenix: true,
    );

    Get.put(HomeworkFileController());
  }
}