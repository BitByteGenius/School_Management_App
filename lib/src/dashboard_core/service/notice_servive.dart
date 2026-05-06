import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/models/notice_model.dart';

class NoticeService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<NoticeModel>> getNotices({
    required String role,
    String? classId,
  }) {
    return _db
        .collection('notices')
        .orderBy('is_pinned', descending: true) // 🔥 pinned first
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snapshot) {
      final allNotices = snapshot.docs.map((doc) {
        return NoticeModel.fromFirestore(doc);
      }).toList();

      // 🔥 FILTER LOGIC
      return allNotices.where((notice) {
        /// COMMON
        if (notice.targetType == 'all') return true;

        /// TEACHER
        if (role == 'teacher') {
          return notice.targetType == 'teacher';
        }

        /// STUDENT
        if (role == 'student') {
          if (notice.targetType == 'student') return true;

          if (notice.targetType == 'class' &&
              notice.targetClassId == classId) {
            return true;
          }
        }

        return false;
      }).toList();
    });
  }
}