/// ================= UPDATED CONTROLLER =================
/// Teacher Period Wise Attendance Controller
library;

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
  var selectedClassName = "".obs;

  var students = <Map<String, dynamic>>[].obs;
  var filteredStudents = <Map<String, dynamic>>[].obs;

  var attendanceStatus = <String, String>{}.obs;

  var isPdfLoading = false.obs;
  var searchQuery = "".obs;
  var isLoading = false.obs;

  /// ================= PERIOD WISE =================

  var selectedPeriod = "1st".obs;

  var selectedSubject = "".obs;

  final periods = [
    "1st",
    "2nd",
    "3rd",
    "4th",
    "5th",
    "6th",
  ];

  /// ================= TEACHER =================

  var teacherName = "".obs;

  /// ================= CHANGE COUNT =================

  var changeCount = <String, int>{}.obs;

  /// ================= MONTHLY REPORT =================

  var monthlyReport = <String, int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadTeacher();
    fetchClasses();
  }

  /// ================= LOAD TEACHER =================

  Future<void> loadTeacher() async {
    try {
      final uid = _auth.currentUser?.uid;

      if (uid == null) return;

      final doc = await _db.collection("teachers").doc(uid).get();

      if (doc.exists) {
        teacherName.value = doc['fullName'] ?? "Teacher";
      }
    } catch (e) {
      print(e);
    }
  }

  /// ================= FETCH CLASSES =================

  Future<void> fetchClasses() async {
    try {
      final teacherId = _auth.currentUser!.uid;

      final teacherDoc = await _db.collection('teachers').doc(teacherId).get();

      final data = teacherDoc.data();

      if (data == null) return;

      final schedules = data['schedules'] ?? [];

      List<Map<String, dynamic>> temp = [];

      for (var s in schedules) {
        final className = s['className'];

        /// Convert Class 3-A -> Class 3
        final pureClass = className.split('-').first.trim();

        temp.add({
          "id": pureClass,
          "name": pureClass,
        });
      }

      /// REMOVE DUPLICATES
      final unique = {for (var e in temp) e['id']: e};

      classes.value = unique.values.toList();

      if (classes.isNotEmpty) {
        selectedClassId.value = classes.first['id'];

        selectedClassName.value = classes.first['name'];

        await fetchStudents();
      }
    } catch (e) {
      print("Fetch Classes Error: $e");
    }
  }

  /// ================= FETCH STUDENTS =================

  Future<void> fetchStudents() async {
    try {
      isLoading.value = true;

      print("Selected Class => ${selectedClassId.value}");

      final snapshot = await _db
          .collection('students')
          .where(
            'classId',
            isEqualTo: selectedClassId.value,
          )
          .get();

      print("Students Found => ${snapshot.docs.length}");

      students.value = snapshot.docs.map((e) {
        final d = e.data();

        return {
          "id": e.id,
          "name": (d['fullName'] ?? "No Name").toString(),
          "rollNo": (d['rollNo'] ?? "0").toString(),
          "image": (d['profileImage'] ?? "").toString(),
        };
      }).toList();

      filteredStudents.assignAll(students);

      attendanceStatus.clear();

      for (var s in students) {
        attendanceStatus[s['id']] = "present";
      }
    } catch (e) {
      print("Fetch Students Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// ================= SEARCH =================

  void search(String value) {
    searchQuery.value = value;

    if (value.isEmpty) {
      filteredStudents.assignAll(
        students,
      );
    } else {
      filteredStudents.value = students.where((s) {
        return s['name'].toLowerCase().contains(
                  value.toLowerCase(),
                ) ||
            s['rollNo'].toString().contains(value);
      }).toList();
    }
  }

  /// ================= PRESENT =================

  void markPresent(String id) {
    attendanceStatus[id] = "present";

    attendanceStatus.refresh();
  }

  /// ================= ABSENT =================

  void markAbsent(String id) {
    attendanceStatus[id] = "absent";

    attendanceStatus.refresh();
  }

  /// ================= STATS =================

  int get total => students.length;

  int get present =>
      attendanceStatus.values.where((e) => e == "present").length;

  int get absent => total - present;

  /// ================= DATE =================

  String _format(DateTime d) {
    return "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";
  }

  /// ================= SUBMIT =================

Future<void> submitAttendance() async {
  try {
    isLoading.value = true;

    final teacher = _auth.currentUser;

    if (teacher == null) return;

    final today = _format(DateTime.now());

    /// =========================================
    /// DUPLICATE CHECK
    /// =========================================

    final existing = await _db
        .collection('student_attendance')
        .where(
          'className',
          isEqualTo: selectedClassName.value,
        )
        .where(
          'period',
          isEqualTo: selectedPeriod.value,
        )
        .where(
          'date',
          isEqualTo: today,
        )
        .get();

    if (existing.docs.isNotEmpty) {
      Get.snackbar(
        "Already Submitted",
        "Attendance already taken for this period",
      );

      return;
    }

    /// =========================================
    /// SAVE ATTENDANCE
    /// =========================================

    final batch = _db.batch();

    for (var s in students) {

      final doc = _db
          .collection('student_attendance')
          .doc();

      batch.set(doc, {

        "studentId": s['id'],

        "studentName": s['name'],

        "rollNo": s['rollNo'],

        "classId": selectedClassId.value,

        "className": selectedClassName.value,

        "teacherId": teacher.uid,

        "teacherName": teacherName.value,

        "period": selectedPeriod.value,

        "subject": selectedSubject.value,

        "date": today,

        "status":
            attendanceStatus[s['id']] ?? "present",

        "created_at":
            FieldValue.serverTimestamp(),
      });
    }

    /// IMPORTANT
    await batch.commit();
     /// ================= ADD ACTIVITY =================

 await _db.collection("activities").add({

  "action": "Attendance Taken",

  "description":
      "${teacherName.value} took attendance for ${selectedClassName.value} (${selectedPeriod.value} Period)",

  "type": "attendance",

  "teacherName": teacherName.value,

  "className": selectedClassName.value,

  "period": selectedPeriod.value,

  "created_at": FieldValue.serverTimestamp(),
});



    Get.snackbar(
      "Success",
      "Attendance submitted successfully",
    );

  } catch (e) {

    print("Attendance Error: $e");

    Get.snackbar(
      "Error",
      e.toString(),
    );

  } finally {

    isLoading.value = false;
  }
}
  /// ================= MONTHLY REPORT =================

  Future<Map<String, int>> getMonthlyReport(
    String classId,
  ) async {
    try {
      final now = DateTime.now();

      final start = DateTime(now.year, now.month, 1);

      final end = DateTime(now.year, now.month + 1, 0);

      final snapshot = await _db
          .collection('student_attendance')
          .where(
            'class_id',
            isEqualTo: classId,
          )
          .where(
            'date',
            isGreaterThanOrEqualTo: _format(start),
          )
          .where(
            'date',
            isLessThanOrEqualTo: _format(end),
          )
          .get();

      int present = 0;

      int total = snapshot.docs.length;

      for (var doc in snapshot.docs) {
        if (doc['status'] == "present") {
          present++;
        }
      }

      return {
        "present": present,
        "absent": total - present,
      };
    } catch (e) {
      print("Monthly Report Error : $e");

      return {
        "present": 0,
        "absent": 0,
      };
    }
  }

  /// ================= PDF =================

 /// ================= PDF =================

Future<void> generateMonthlyPdf(String classId) async {
  try {
    isPdfLoading.value = true;

    final pdf = pw.Document();

    final now = DateTime.now();

    final start = DateTime(
      now.year,
      now.month,
      1,
    );

    final end = DateTime(
      now.year,
      now.month + 1,
      0,
    );

    /// ================= FETCH ATTENDANCE =================

    final attendanceSnap = await _db
        .collection('student_attendance')
        .where(
          'classId', // ✅ FIXED
          isEqualTo: classId,
        )
        .where(
          'date',
          isGreaterThanOrEqualTo: _format(start),
        )
        .where(
          'date',
          isLessThanOrEqualTo: _format(end),
        )
        .get();

    if (attendanceSnap.docs.isEmpty) {
      Get.snackbar(
        "No Data",
        "No attendance found for this month",
      );

      return;
    }

    /// ================= TOTAL =================

    int totalPresent = 0;
    int totalAbsent = 0;

    for (var doc in attendanceSnap.docs) {
      final data = doc.data();

      if (data['status'] == "present") {
        totalPresent++;
      } else {
        totalAbsent++;
      }
    }

    /// ================= PDF PAGE =================

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,

        build: (context) => [

          /// ================= TITLE =================

          pw.Center(
            child: pw.Text(
              "Monthly Attendance Report",
              style: pw.TextStyle(
                fontSize: 24,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),

          pw.SizedBox(height: 20),

          /// ================= INFO =================

          pw.Text(
            "Class : $classId",
            style: pw.TextStyle(
              fontSize: 16,
              fontWeight: pw.FontWeight.bold,
            ),
          ),

          pw.Text(
            "Month : ${now.month}-${now.year}",
            style: const pw.TextStyle(
              fontSize: 16,
            ),
          ),

          pw.Text(
            "Generated On : ${DateTime.now()}",
          ),

          pw.SizedBox(height: 20),

          /// ================= SUMMARY =================

          pw.Container(
            padding: const pw.EdgeInsets.all(14),

            decoration: pw.BoxDecoration(
              border: pw.Border.all(),
            ),

            child: pw.Row(
              mainAxisAlignment:
                  pw.MainAxisAlignment.spaceAround,

              children: [

                pw.Column(
                  children: [

                    pw.Text(
                      "$totalPresent",
                      style: pw.TextStyle(
                        fontSize: 20,
                        fontWeight:
                            pw.FontWeight.bold,
                      ),
                    ),

                    pw.Text("Present"),
                  ],
                ),

                pw.Column(
                  children: [

                    pw.Text(
                      "$totalAbsent",
                      style: pw.TextStyle(
                        fontSize: 20,
                        fontWeight:
                            pw.FontWeight.bold,
                      ),
                    ),

                    pw.Text("Absent"),
                  ],
                ),
              ],
            ),
          ),

          pw.SizedBox(height: 25),

          /// ================= TABLE =================

          pw.Table.fromTextArray(
            border: pw.TableBorder.all(),

            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
            ),

            cellAlignment: pw.Alignment.centerLeft,

            headers: [
              "Student",
              "Roll",
              "Date",
              "Period",
              "Subject",
              "Status",
              "Teacher",
            ],

            data: attendanceSnap.docs.map((e) {

              final d = e.data();

              return [

                d['studentName']?.toString() ?? "", // ✅ FIXED

                d['rollNo']?.toString() ?? "", // ✅ FIXED

                d['date']?.toString() ?? "",

                d['period']?.toString() ?? "",

                d['subject']?.toString() ?? "",

                d['status']?.toString() ?? "",

                d['teacherName']?.toString() ?? "", // ✅ FIXED
              ];

            }).toList(),
          ),
        ],
      ),
    );

    /// ================= OPEN PDF =================

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async {
        return pdf.save();
      },
    );

  } catch (e) {

    print("PDF ERROR : $e");

    Get.snackbar(
      "PDF Error",
      e.toString(),
    );

  } finally {

    isPdfLoading.value = false;
  }

}
}
