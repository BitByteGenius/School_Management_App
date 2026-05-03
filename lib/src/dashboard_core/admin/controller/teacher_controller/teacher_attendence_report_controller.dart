import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class TeacherReportController extends GetxController {
  var selectedMonth = DateTime.now().obs;

  var report = <Map<String, dynamic>>[].obs;

  // ================= EXPORT PDF =================
  Future<void> exportToPDF() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                "Teacher Monthly Attendance Report",
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.SizedBox(height: 10),

              pw.Text(
                "Month: ${selectedMonth.value.month}-${selectedMonth.value.year}",
              ),

              pw.SizedBox(height: 20),

              pw.Table(
                border: pw.TableBorder.all(),
                children: [
                  /// HEADER
                  pw.TableRow(
                    children: [
                      _cell("Name"),
                      _cell("Total"),
                      _cell("Present"),
                      _cell("Absent"),
                      _cell("%"),
                    ],
                  ),

                  /// DATA
                  ...report.map((r) {
                    return pw.TableRow(
                      children: [
                        _cell(r['name']),
                        _cell(r['total'].toString()),
                        _cell(r['present'].toString()),
                        _cell(r['absent'].toString()),
                        _cell("${r['percentage'].toStringAsFixed(0)}%"),
                      ],
                    );
                  }).toList(),
                ],
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
    );
  }

  // ================= FETCH REPORT =================
  Future<void> fetchMonthlyReport() async {
    try {
      final start = DateTime(
        selectedMonth.value.year,
        selectedMonth.value.month,
        1,
      );

      final end = DateTime(
        selectedMonth.value.year,
        selectedMonth.value.month + 1,
        0,
      );

      final startStr = start.toIso8601String().split('T').first;
      final endStr = end.toIso8601String().split('T').first;

      final attendanceSnapshot = await FirebaseFirestore.instance
          .collection('Teacher_attendance')
          .where('date', isGreaterThanOrEqualTo: startStr)
          .where('date', isLessThanOrEqualTo: endStr)
          .get();

      final teachersSnapshot =
          await FirebaseFirestore.instance.collection('teachers').get();

      List<Map<String, dynamic>> tempReport = [];

      for (var teacher in teachersSnapshot.docs) {
        final teacherId = teacher.id;

        final records = attendanceSnapshot.docs
            .where((doc) => doc['teacherId'] == teacherId)
            .toList();

        int total = records.length;

        int present = records
            .where((e) => e['status'] == 'present')
            .length;

        int absent = records
            .where((e) => e['status'] == 'absent')
            .length;

        double percentage =
            total == 0 ? 0 : (present / total) * 100;

        tempReport.add({
          "name": teacher.data()['fullName'] ?? '',
          "total": total,
          "present": present,
          "absent": absent,
          "percentage": percentage,
        });
      }

      report.value = tempReport;
    } catch (e) {
      print("❌ Error in report: $e");
    }
  }

  // ================= HELPER =================
  pw.Widget _cell(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(6),
      child: pw.Text(text),
    );
  }
}