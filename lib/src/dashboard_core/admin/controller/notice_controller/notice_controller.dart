import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:esc/src/dashboard_core/admin/models/notice_model.dart';

class NoticeController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  var notices = <NoticeModel>[].obs;
  var isLoading = true.obs;

  var selectedCategory = 'All'.obs;
  var selectedClass = 'All'.obs;

  var classList = <String>[].obs;

  // 🔥 ROLE SYSTEM
  String role = 'student';
  String? classId = 'class_10A';

  @override
  void onInit() {
    super.onInit();
    fetchClasses();
    fetchNotices();
  }

  // 🔥 CLASSES FROM FIREBASE
  void fetchClasses() {
    _db.collection('classes').snapshots().listen((snapshot) {
      classList.value =
          snapshot.docs.map((e) => e['name'].toString()).toList();
    });
  }

  // 🔥 NOTICES
  void fetchNotices() {
    isLoading.value = true;

    _db.collection('notices')
        .orderBy('created_at', descending: true)
        .snapshots()
        .listen((snapshot) {
      notices.value =
          snapshot.docs.map((e) => NoticeModel.fromFirestore(e)).toList();

      isLoading.value = false;
    });
  }

  // 🔥 FINAL FILTER LOGIC (FIXED)
  List<NoticeModel> get filteredNotices {
  return notices.where((n) {

    // 🔵 CATEGORY FILTER
    if (selectedCategory.value != 'All' &&
        n.category.toLowerCase() != selectedCategory.value.toLowerCase()) {
      return false;
    }

    // 🔵 ROLE FILTER (PRIMARY LOGIC)
    if (role == 'admin' || role == 'teacher') {
      // full access → continue to next filter
    } else if (role == 'student') {

      if (n.targetType == 'all') return true;

      if (n.targetType == 'student') return true;

      if (n.targetType == 'class') {
        if (n.targetClassId == null) return true;

        if (n.targetClassId != classId) {
          return false;
        }
      }
    }

    // 🔵 CLASS DROPDOWN FILTER (SECONDARY FILTER)
    if (selectedClass.value != 'All') {

  final selected = selectedClass.value.toLowerCase().trim();
  final noticeClass = (n.targetClassId ?? '')
      .toLowerCase()
      .trim();

  if (n.targetType == 'class') {

    // 🔥 allow null class ONLY for old data
    if (noticeClass.isEmpty) return true;

    if (noticeClass != selected) {
      return false;
    }
  }
}

    return true; // 🔥 IMPORTANT FINAL RETURN
  }).toList();
}
}

