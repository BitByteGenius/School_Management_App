import 'package:esc/src/dashboard_core/admin/controller/student_controller/add_edit_teacher_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/subjects_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/teacher_controller/teacher_attendence_percentage_controller.dart';
import 'package:get/get.dart';

class TeacherBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddEditTeacherController());
    Get.lazyPut<AttendanceController>(() => AttendanceController(), fenix: true);
    Get.lazyPut<SubjectController>(() => SubjectController(), fenix: true);
  }
}
