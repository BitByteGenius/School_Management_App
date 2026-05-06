import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class AddNoticeController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  var isLoading = false.obs;

  var category = 'general'.obs;
  var targetType = 'all'.obs;
  var selectedClass = Rxn<String>();

  var classList = <String>[].obs;

  String teacherId = '';
  String teacherName = '';

  @override
  void onInit() {
    super.onInit();
    fetchClasses();
  }

  void fetchClasses() {
    _db.collection('classes').snapshots().listen((snapshot) {
      classList.value =
          snapshot.docs.map((e) => e['name'].toString()).toList();
    });
  }

  Future<void> sendNotice({
    required String title,
    required String content,
    bool isPinned = false,
  }) async {
    if (title.trim().isEmpty || content.trim().isEmpty) {
      Get.snackbar("Error", "Title and Content cannot be empty");
      return;
    }

    try {
      isLoading.value = true;

      await _db.collection('notices').add({
        'title': title,
        'content': content,
        'category': category.value,
        'target_type': targetType.value,

        // ✅ FIXED CLASS SAVE
        'target_class_id': targetType.value == 'class'
            ? (selectedClass.value ?? '').toLowerCase().trim()
            : null,

        'is_pinned': isPinned,
        'created_by': teacherId.isNotEmpty ? teacherId : "admin",
        'created_by_name':
            teacherName.isNotEmpty ? teacherName : "Admin",
        'created_at': FieldValue.serverTimestamp(),
      });

      Get.back();
      Get.snackbar("Success", "Notice sent successfully");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}