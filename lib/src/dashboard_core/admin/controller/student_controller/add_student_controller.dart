import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/models/admin_student.model.dart';
import 'package:esc/src/dashboard_core/service/add_student_service.dart';
import 'package:get/get.dart';


class StudentController extends GetxController {

  final AddStudentService _service = AddStudentService();

  var students = <StudentModel>[].obs;
  var isLoading = false.obs;

  var searchQuery = ''.obs;
  var selectedClass = 'All'.obs;
  var classes = <String>[].obs;

  @override
  void onInit() {
    fetchStudents();
    super.onInit();
  }



  // 🔥 REALTIME FETCH
  void fetchStudents() {
  isLoading.value = true;

  _service.getStudentsStream().listen(
    (data) {
      students.value = data;

      final uniqueClasses =
    students.map((e) => e.classId ?? '').toSet().toList();

      classes.value = ['All', ...uniqueClasses];

      isLoading.value = false;
    },
    onError: (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    },
    onDone: () {
      isLoading.value = false;
    },
  );
}

  // 🔍 FILTER
  List<StudentModel> get filteredStudents {
    return students.where((s) {
      final matchesSearch =
          s.fullName.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
          (s.rollNumber ?? '').contains(searchQuery.value);

      final matchesClass =
    selectedClass.value == 'All' ||
    s.classId?.trim() == selectedClass.value.trim();

      return matchesSearch && matchesClass;
    }).toList();
  }

  // ➕ ADD
  Future<void> addStudent(StudentModel student) async {
    await _service.addStudent(student);
  }

  // ✏️ UPDATE
  Future<void> updateStudent(StudentModel student) async {
    await _service.updateStudent(student);
  }

  // ❌ DELETE
  Future<void> deleteStudent(String id) async {
    await _service.deleteStudent(id);
  }

//===================Get students by class id====================

Stream<List<StudentModel>> getStudentsByClassId(String classId) {
  return FirebaseFirestore.instance
      .collection('students')
      .where('classId', isEqualTo: classId)
      .snapshots()
      .map((snapshot) {
        return snapshot.docs
            .map((doc) => StudentModel.fromMap(doc.id, doc.data()))
            .toList();
      });
}
}