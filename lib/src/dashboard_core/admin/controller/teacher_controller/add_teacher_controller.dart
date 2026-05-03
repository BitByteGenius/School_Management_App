import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TeacherController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  var isLoading = false.obs;
  var teachers = <Map<String, dynamic>>[].obs;
  var subjects = <String>[].obs;

  var searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTeachers();
  }

  // 🔥 Fetch Teachers (Realtime)
  void fetchTeachers() {
    isLoading.value = true;

    _db.collection('teachers').snapshots().listen((snapshot) {
      teachers.value = snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return data;
      }).toList();

      isLoading.value = false;
    });
  }

  // 🔍 Filter Logic (same as your provider)
  List<Map<String, dynamic>> get filteredTeachers {
    if (searchQuery.value.isEmpty) return teachers;

    return teachers.where((t) {
      final name = (t['fullName'] ?? '').toString().toLowerCase();
      return name.contains(searchQuery.value.toLowerCase());
    }).toList();
  }
}