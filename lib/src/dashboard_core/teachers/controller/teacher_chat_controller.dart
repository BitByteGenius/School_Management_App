import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class TeacherChatController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  final String roomId = "staff_chat";

  /// ================= GET TEACHER NAME =================
  Future<String> getTeacherName(String teacherId) async {
    final doc = await _db.collection("teachers").doc(teacherId).get();

    if (doc.exists) {
      return doc.data()?["fullName"] ?? "Teacher";
    }
    return "Teacher";
  }

  /// ================= SEND MESSAGE =================
  Future<void> sendMessage({
    required String teacherId,
    required String text,
  }) async {
    final teacherName = await getTeacherName(teacherId);

    await _db
        .collection("chat_rooms")
        .doc(roomId)
        .collection("messages")
        .add({
      "text": text.trim(),
      "senderId": teacherId,
      "senderName": teacherName, // ✅ always correct from DB
      "time": FieldValue.serverTimestamp(),
    });
  }

  /// ================= STREAM MESSAGES =================
  Stream<QuerySnapshot> getMessages() {
    return _db
        .collection("chat_rooms")
        .doc(roomId)
        .collection("messages")
        .orderBy("time", descending: true)
        .snapshots();
  }
}