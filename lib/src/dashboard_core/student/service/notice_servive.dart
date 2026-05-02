import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/student/models/notice_model.dart';

class NoticeService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String userClassId = "class_10A";

  Stream<List<NoticeModel>> getNotices() {
    return _db
        .collection('notices')
        .orderBy('is_pinned', descending: true)
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => NoticeModel.fromFirestore(doc))
          .where((notice) {
        if (notice.targetType == 'all') return true;

        if (notice.targetType == 'class') {
          return notice.targetClassId == userClassId; 
        }

        return false;
      }).toList();
    });
  }
}