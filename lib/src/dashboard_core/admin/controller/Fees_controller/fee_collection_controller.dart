
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class FeeCollectionController extends GetxController {

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  RxBool loading = false.obs;

  /// STUDENTS
  RxList<QueryDocumentSnapshot<Map<String, dynamic>>>
      students =
      <QueryDocumentSnapshot<
          Map<String, dynamic>>>[]
          .obs;

  /// CLASSES
  RxList<String> classes =
      <String>[].obs;

  /// FILTERS
  RxString selectedClass = "".obs;

  TextEditingController searchController =
      TextEditingController();

  @override
  void onInit() {

    super.onInit();

    fetchClasses();

    fetchStudents();
  }

  /// ==========================
  /// FETCH CLASSES
  /// ==========================

  Future<void> fetchClasses() async {

    try {

      final snapshot =
          await firestore
              .collection("classes")
              .get();

      classes.value =
          snapshot.docs.map((e) {

        return e["name"]
            .toString();

      }).toList();

    } catch (e) {

      Get.snackbar(
        "Error",
        e.toString(),
      );
    }
  }

  /// ==========================
  /// FETCH STUDENTS
  /// ==========================

  Future<void> fetchStudents() async {

    try {

      loading.value = true;

      Query<Map<String, dynamic>> query =
          firestore.collection(
            "students",
          );

      if (selectedClass
          .value
          .isNotEmpty) {

        query = query.where(
          "classId",
          isEqualTo:
              selectedClass.value,
        );
      }

      final snapshot =
          await query.get();

      List<QueryDocumentSnapshot<
          Map<String, dynamic>>> temp =
          snapshot.docs;

      /// FETCH TOTAL FEE
      for (var student in temp) {

        final studentData =
            student.data();

        final classId =
            studentData["classId"];

        final feeSnapshot =
            await firestore
                .collection(
                    "fee_structures")
                .where(
                  "classId",
                  isEqualTo: classId,
                )
                .limit(1)
                .get();

        double totalFee = 0;

        if (feeSnapshot
            .docs
            .isNotEmpty) {

          final fee =
              feeSnapshot
                  .docs
                  .first
                  .data();

          totalFee =
              (fee["tuitionFee"] ?? 0)
                      .toDouble() +
                  (fee["examFee"] ?? 0)
                      .toDouble() +
                  (fee["transportFee"] ??
                          0)
                      .toDouble() +
                  (fee["hostelFee"] ?? 0)
                      .toDouble() +
                  (fee["libraryFee"] ??
                          0)
                      .toDouble() +
                  (fee["admissionFee"] ??
                          0)
                      .toDouble();

          await firestore
              .collection("students")
              .doc(student.id)
              .update({

            "totalFee": totalFee,

            "dueFee":
                totalFee -
                    ((studentData[
                                "paidFee"] ??
                            0)
                        .toDouble()),
          });
        }
      }

      final updated =
          await query.get();

      students.value =
          updated.docs;

    } catch (e) {

      Get.snackbar(
        "Error",
        e.toString(),
      );

    } finally {

      loading.value = false;
    }
  }

  /// ==========================
  /// SEARCH
  /// ==========================

  List<QueryDocumentSnapshot<
      Map<String, dynamic>>>
  get filteredStudents {

    if (searchController
        .text
        .isEmpty) {

      return students;
    }

    return students.where((e) {

      final data = e.data();

      return data["fullName"]
          .toString()
          .toLowerCase()
          .contains(
            searchController.text
                .toLowerCase(),
          );

    }).toList();
  }

  /// ==========================
  /// COLLECT FEE
  /// ==========================

  Future<void> collectFee({

    required String studentId,

    required String studentName,

    required double amount,

    required double totalFee,

    required double paidFee,

    required String paymentMode,

  }) async {

    try {

      if (amount <= 0) {

        Get.snackbar(
          "Error",
          "Enter valid amount",
          backgroundColor:
              Colors.red,
          colorText:
              Colors.white,
        );

        return;
      }

      loading.value = true;

      final updatedPaid =
          paidFee + amount;

      final updatedDue =
          totalFee - updatedPaid;

      /// UPDATE STUDENT
      await firestore
          .collection("students")
          .doc(studentId)
          .update({

        "paidFee":
            updatedPaid,

        "dueFee":
            updatedDue,
      });

      /// SAVE HISTORY
      await firestore
          .collection(
              "fee_payments")
          .add({

        "studentId":
            studentId,

        "studentName":
            studentName,

        "amount":
            amount,

        "paymentMode":
            paymentMode,

        "status":
            "Paid",

        "createdAt":
            Timestamp.now(),
      });

      Get.snackbar(
        "Success",
        "Fee Collected Successfully",
        backgroundColor:
            Colors.green,
        colorText:
            Colors.white,
      );

      fetchStudents();

    } catch (e) {

      Get.snackbar(
        "Error",
        e.toString(),
      );

    } finally {

      loading.value = false;
    }
  }

  /// ==========================
  /// SEND NOTICE
  /// ==========================

  Future<void> sendFeeNotice({

    required String studentId,

    required String studentName,

    required double due,

  }) async {

    try {

      await firestore
          .collection(
              "notifications")
          .add({

        "studentId":
            studentId,

        "studentName":
            studentName,

        "title":
            "Fee Due Notice",

        "message":
            "Dear $studentName, your pending fee is ₹$due",

        "dueAmount":
            due,

        "type":
            "fee_notice",

        "createdAt":
            Timestamp.now(),
      });

      Get.snackbar(
        "Success",
        "Fee Notice Sent",
        backgroundColor:
            Colors.orange,
        colorText:
            Colors.white,
      );

    } catch (e) {

      Get.snackbar(
        "Error",
        e.toString(),
      );
    }
  }

  /// ==========================
  /// DOWNLOAD PDF REPORT
  /// ==========================

  Future<void> downloadStudentReport({

    required String studentName,

  }) async {

    try {

      loading.value = true;

      final studentDoc =
          await firestore
              .collection("students")
              .where(
                "fullName",
                isEqualTo:
                    studentName,
              )
              .limit(1)
              .get();

      if (studentDoc.docs.isEmpty) {

        Get.snackbar(
          "Error",
          "Student Not Found",
        );

        return;
      }

      final student =
          studentDoc
              .docs
              .first
              .data();

      /// IMPORTANT
      /// REMOVE orderBy
      final payments =
          await firestore
              .collection(
                  "fee_payments")
              .where(
                "studentName",
                isEqualTo:
                    studentName,
              )
              .get();

      double totalPaid = 0;

      for (var e
          in payments.docs) {

        totalPaid +=
            (e["amount"] ?? 0)
                .toDouble();
      }

      final totalFee =
          (student["totalFee"] ?? 0)
              .toDouble();

      final due =
          totalFee - totalPaid;

      final pdf =
          pw.Document();

      pdf.addPage(

        pw.MultiPage(

          pageFormat:
              PdfPageFormat.a4,

          build: (context) => [

            pw.Center(
              child: pw.Text(

                "STUDENT FEE REPORT",

                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight:
                      pw.FontWeight.bold,
                ),
              ),
            ),

            pw.SizedBox(height: 20),

            pw.Container(

              padding:
                  const pw.EdgeInsets.all(
                      12),

              decoration:
                  pw.BoxDecoration(
                border:
                    pw.Border.all(),
              ),

              child: pw.Column(

                crossAxisAlignment:
                    pw.CrossAxisAlignment
                        .start,

                children: [

                  pw.Text(
                    "Student Name : ${student["fullName"]}",
                  ),

                  pw.SizedBox(height: 5),

                  pw.Text(
                    "Class : ${student["classId"]}",
                  ),

                  pw.SizedBox(height: 5),

                  pw.Text(
                    "Total Fee : ₹$totalFee",
                  ),

                  pw.SizedBox(height: 5),

                  pw.Text(
                    "Paid Fee : ₹$totalPaid",
                  ),

                  pw.SizedBox(height: 5),

                  pw.Text(
                    "Due Fee : ₹$due",
                  ),
                ],
              ),
            ),

            pw.SizedBox(height: 25),

            pw.Text(

              "PAYMENT HISTORY",

              style: pw.TextStyle(
                fontSize: 18,
                fontWeight:
                    pw.FontWeight.bold,
              ),
            ),

            pw.SizedBox(height: 10),

            pw.Table.fromTextArray(

              border:
                  pw.TableBorder.all(),

              headers: [

                "Amount",

                "Mode",

                "Status",

                "Date & Time",
              ],

              data: payments.docs.map(
                (e) {

                  final data =
                      e.data();

                  String date =
                      "N/A";

                  if (data[
                          "createdAt"] !=
                      null) {

                    date = DateFormat(
                      "dd MMM yyyy hh:mm a",
                    ).format(
                      (data["createdAt"]
                              as Timestamp)
                          .toDate(),
                    );
                  }

                  return [

                    "₹${data["amount"]}",

                    data["paymentMode"],

                    data["status"],

                    date,
                  ];
                },
              ).toList(),
            ),
          ],
        ),
      );

      loading.value = false;

await Printing.layoutPdf(
  onLayout: (PdfPageFormat format) async {
    return pdf.save();
  },
);

Get.snackbar(
  "Success",
  "Fee Report Ready",

  backgroundColor: Colors.green,

  colorText: Colors.white,
);

      Get.snackbar(
        "Success",
        "PDF Downloaded",
        backgroundColor:
            Colors.green,
        colorText:
            Colors.white,
      );

    } catch (e) {

      Get.snackbar(
        "Error",
        e.toString(),
      );

    } finally {

      loading.value = false;
    }
  }
}