import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class TeacherAttendanceController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var classes = <Map<String, dynamic>>[].obs;
  var selectedClassId = "".obs;

  var students = <Map<String, dynamic>>[].obs;
  var filteredStudents = <Map<String, dynamic>>[].obs;

  var attendanceStatus = <String, String>{}.obs;

  var isPdfLoading = false.obs;

  var searchQuery = "".obs;
  var isLoading = false.obs;

  //=====mark present=====
  var changeCount = <String, int>{}.obs;

  /// 📊 Monthly Report State (optional but useful)
  var monthlyReport = <String, int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchClasses();
  }

  // 🔹 FETCH CLASSES
  Future<void> fetchClasses() async {
    final snapshot = await _db.collection('classes').get();

    classes.value = snapshot.docs.map((e) {
      return {"id": e.id, "name": e['name']};
    }).toList();

    if (classes.isNotEmpty) {
      selectedClassId.value = classes.first['id'];
      await fetchStudents();
      await loadMonthlyReport(); // 🔥 auto load report
    }
  }

  // 🔹 FETCH STUDENTS
  Future<void> fetchStudents() async {
    try {
      isLoading.value = true;

      final snapshot = await _db
          .collection('students')
          .where('classId', isEqualTo: selectedClassId.value)
          .get();

      students.value = snapshot.docs.map((e) {
  final d = e.data();

   return {
    "id": e.id,
    "name": (d['name'] ?? d['fullName'] ?? "No Name").toString(),
    "rollNo": (d['rollNo'] ?? d['rollNumber'] ?? "0").toString(),
    "image": (d['image'] ?? "").toString(),
  };
}).toList();

      filteredStudents.assignAll(students);

      /// default absent
      attendanceStatus.clear();
      for (var s in students) {
        attendanceStatus[s['id']] = "absent";
      }
    } catch (e) {
      print("Fetch Students Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // 🔍 SEARCH
  void search(String value) {
    searchQuery.value = value;

    if (value.isEmpty) {
      filteredStudents.assignAll(students);
    } else {
      filteredStudents.value = students.where((s) {
        return s['name'].toLowerCase().contains(value.toLowerCase()) ||
            s['rollNo'].toString().contains(value);
      }).toList();
    }
  }

  // ✅ MARK PRESENT
   void markPresent(String id) {
  final current = attendanceStatus[id];

  if (current == "present") return;

  if ((changeCount[id] ?? 0) >= 1) return;

  attendanceStatus[id] = "present";
  changeCount[id] = (changeCount[id] ?? 0) + 1;

  attendanceStatus.refresh();
}

  // ❌ MARK ABSENT
  void markAbsent(String id) {
  final current = attendanceStatus[id];

  if (current == "absent") return;

  if ((changeCount[id] ?? 0) >= 1) return;

  attendanceStatus[id] = "absent";
  changeCount[id] = (changeCount[id] ?? 0) + 1;

  attendanceStatus.refresh();
}

  // 📊 STATS
  int get total => students.length;

  int get present =>
      attendanceStatus.values.where((e) => e == "present").length;

  int get absent => total - present;

  // ===============================
  // 📊 MONTHLY REPORT (FIXED)
  // ===============================

  Future<Map<String, int>> getMonthlyReport(String classId) async {
    try {
      final now = DateTime.now();
      final start = DateTime(now.year, now.month, 1);
      final end = DateTime(now.year, now.month + 1, 0);

      final snapshot = await _db
          .collection('student_attendence') // ✅ YOUR COLLECTION NAME
          .where('class_id', isEqualTo: classId)
          .where('date', isGreaterThanOrEqualTo: _format(start))
          .where('date', isLessThanOrEqualTo: _format(end))
          .get();

      int present = 0;
      int total = snapshot.docs.length;

      for (var doc in snapshot.docs) {
        if (doc['status'] == "present") present++;
      }

      return {
        "present": present,
        "absent": total - present,
      };
    } catch (e) {
      print("Monthly Report Error: $e");
      return {"present": 0, "absent": 0};
    }
  }

  /// 🔥 LOAD INTO STATE (BEST PRACTICE)
  Future<void> loadMonthlyReport() async {
    if (selectedClassId.value.isEmpty) return;

    monthlyReport.value = await getMonthlyReport(selectedClassId.value);
  }

  /// 📅 DATE FORMAT (IMPORTANT)
  String _format(DateTime d) =>
      "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";

//--------submit attendance--------
  Future<void> submitAttendance() async {
    try {
      isLoading.value = true;

      final teacherId = _auth.currentUser?.uid;

      final batch = _db.batch();

      for (var s in students) {
        final doc = _db.collection('student_attendence').doc();

        batch.set(doc, {
          "student_id": s['id'],
          "class_id": selectedClassId.value,
          "teacher_id": teacherId, // ✅ NOW USED
          "date": _format(DateTime.now()),
          "status": attendanceStatus[s['id']],
        });
      }

      await batch.commit();

      Get.snackbar("Success", "Attendance submitted");
    } catch (e) {
      print("Submit Error: $e");
    } finally {
      isLoading.value = false;
    }
  } 


//================Attendence pdf report generation================

Future<void> generateMonthlyPdf(String classId) async {
  final pdf = pw.Document();
  isPdfLoading.value = true;
  final report = await getMonthlyReport(classId);

  final snapshot = await _db
      .collection('student_attendence')
      .where('class_id', isEqualTo: classId)
      .get();

  // Group by student
  Map<String, int> presentCount = {};

  for (var doc in snapshot.docs) {
    final data = doc.data();
    final studentId = data['student_id'];

    if (data['status'] == "present") {
      presentCount[studentId] =
          (presentCount[studentId] ?? 0) + 1;
    }
  }

  pdf.addPage(
    pw.Page(
      build: (pw.Context context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text("Monthly Attendance Report",
                style: pw.TextStyle(fontSize: 20)),

            pw.SizedBox(height: 10),

            pw.Text("Class: $classId"),
            pw.Text("Present: ${report['present']}"),
            pw.Text("Absent: ${report['absent']}"),

            pw.SizedBox(height: 20),

            pw.Table.fromTextArray(
              headers: ["Student ID", "Present Days"],
              data: presentCount.entries.map((e) {
                return [e.key, e.value.toString()];
              }).toList(),
            ),
          ],
        );
      },
    ),
  );

  // 📥 Open / Print / Download
  await Printing.layoutPdf(
    onLayout: (PdfPageFormat format) async => pdf.save(),
  );
}

}
