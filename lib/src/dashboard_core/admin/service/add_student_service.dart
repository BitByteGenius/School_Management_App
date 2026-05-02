import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/models/admin_student.model.dart';

class AddStudentService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ✅ GET (one-time fetch)
  Future<List<StudentModel>> getStudents() async {
    final snapshot = await _db.collection('students').get();

    return snapshot.docs
        .map((doc) => StudentModel.fromMap(doc.id, doc.data()))
        .toList();
  }

  // ✅ REALTIME STREAM
  Stream<List<StudentModel>> getStudentsStream() {
    return _db.collection('students').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => StudentModel.fromMap(doc.id, doc.data()))
          .toList();
    });
  }

  // ➕ ADD
  Future<void> addStudent(StudentModel student) async {
    await _db.collection('students').add(student.toMap());
  }

  // ✏️ UPDATE
  Future<void> updateStudent(StudentModel student) async {
    await _db
        .collection('students')
        .doc(student.id)
        .update(student.toMap());
  }

  // ❌ DELETE
  Future<void> deleteStudent(String id) async {
    await _db.collection('students').doc(id).delete();
  }
}