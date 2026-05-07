import 'package:esc/src/dashboard_core/admin/models/teacher_model.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TeacherController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  var isLoading = false.obs;
  var teachers = <TeacherModel>[].obs;

  var searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTeachers();
  }

  void fetchTeachers() {
    isLoading.value = true;

    _db.collection('teachers').snapshots().listen((snapshot) {
      teachers.value = snapshot.docs.map((doc) {
        return TeacherModel.fromMap(doc.data(), doc.id);
      }).toList();

      isLoading.value = false;
    });
  }

  List<TeacherModel> get filteredTeachers {
    if (searchQuery.value.isEmpty) return teachers;

    return teachers.where((t) {
      return t.fullName
          .toLowerCase()
          .contains(searchQuery.value.toLowerCase());
    }).toList();
  }
}