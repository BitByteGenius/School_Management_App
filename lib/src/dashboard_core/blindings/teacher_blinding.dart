import 'package:esc/src/dashboard_core/admin/controller/class_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/class_promotion_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/dashboard_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/student_controller/add_student_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/teacher_controller/attendence&profile_teacher_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/subjects_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/teacher_controller/teacher_attendence_percentage_controller.dart';
import 'package:esc/src/dashboard_core/teachers/controller/home_works_controllers/home_work_controller.dart';
import 'package:esc/src/dashboard_core/teachers/controller/home_works_controllers/homework_file_pick_controller.dart';
import 'package:get/get.dart';

class TeacherBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddEditTeacherController());
    Get.lazyPut(() => AttendanceController(), fenix: true);
    Get.lazyPut(() => SubjectController(), fenix: true);
    Get.lazyPut<ClassController>(
      () => ClassController(),
      fenix: true,
    );
    

     Get.lazyPut<StudentController>(
      () => StudentController(),
      fenix: true,
    );

    Get.lazyPut(
      () => ClassPromotionController(),
    );

    Get.lazyPut<DashboardController>(
      () => DashboardController(),
      fenix: true,
    );

    Get.lazyPut<HomeworkFileController>(
  () => HomeworkFileController(),
  fenix: true,
);

Get.lazyPut<HomeworkController>(
  () => HomeworkController(),
  fenix: true,
);
  }
}
