import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/models/admin_student.model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/student_fee_installment_model.dart';

class StudentFeeSetupController
    extends GetxController {

  final _db = FirebaseFirestore.instance;

var classStudents = <StudentModel>[].obs;

  // =========================================================
  // DROPDOWN SELECTIONS
  // =========================================================

  var selectedClassId = ''.obs;
  var selectedStudentId = ''.obs;

  // =========================================================
  // STUDENT LIST
  // =========================================================


  // =========================================================
  // TEXT CONTROLLERS
  // =========================================================

  final totalFeeCtrl =
      TextEditingController();

  final discountCtrl =
      TextEditingController();

  final transportCtrl =
      TextEditingController();

  final hostelCtrl =
      TextEditingController();

  final installment1Ctrl =
      TextEditingController();

  final installment2Ctrl =
      TextEditingController();

  final installment3Ctrl =
      TextEditingController();

  // =========================================================
  // DUE DATES
  // =========================================================

  var dueDate1 = ''.obs;
  var dueDate2 = ''.obs;
  var dueDate3 = ''.obs;

  // =========================================================
  // FINAL FEE
  // =========================================================

  var finalFee = 0.0.obs;

  // =========================================================
  // LOADING
  // =========================================================

  var isSaving = false.obs;

  // =========================================================
  // FETCH STUDENTS BY CLASS
  // =========================================================

  Future<void> fetchStudentsByClass(String classId) async {
  try {

    final snapshot = await _db
        .collection("students")
        .where("classId", isEqualTo: classId)
        .get();

    classStudents.value = snapshot.docs
        .map(
          (e) => StudentModel.fromMap(
            e.id,
            e.data(),
          ),
        )
        .toList();

  } catch (e) {
    Get.snackbar(
      "Error",
      e.toString(),
    );
  }
}

  // =========================================================
  // CALCULATE FINAL FEE
  // =========================================================

  void calculateFee() {

    final academicFee =
        double.tryParse(
              totalFeeCtrl.text,
            ) ??
            0;

    final transportFee =
        double.tryParse(
              transportCtrl.text,
            ) ??
            0;

    final hostelFee =
        double.tryParse(
              hostelCtrl.text,
            ) ??
            0;

    final discount =
        double.tryParse(
              discountCtrl.text,
            ) ??
            0;

    finalFee.value =
        (academicFee +
                transportFee +
                hostelFee) -
            discount;
  }

  // =========================================================
  // GENERATE INSTALLMENTS
  // =========================================================

  List<FeeInstallmentModel>
      generateInstallments() {

    return [

      FeeInstallmentModel(
        installmentNo: 1,

        amount:
            double.tryParse(
                  installment1Ctrl.text,
                ) ??
                0,

        dueDate: dueDate1.value,

        paidAmount: 0,

        status: "pending",
      ),

      FeeInstallmentModel(
        installmentNo: 2,

        amount:
            double.tryParse(
                  installment2Ctrl.text,
                ) ??
                0,

        dueDate: dueDate2.value,

        paidAmount: 0,

        status: "pending",
      ),

      FeeInstallmentModel(
        installmentNo: 3,

        amount:
            double.tryParse(
                  installment3Ctrl.text,
                ) ??
                0,

        dueDate: dueDate3.value,

        paidAmount: 0,

        status: "pending",
      ),
    ];
  }

  // =========================================================
  // SAVE FEE STRUCTURE
  // =========================================================

  Future<void> saveFeeSetup() async {

    try {

      if (selectedStudentId.value.isEmpty) {

        Get.snackbar(
          "Error",
          "Please select student",
        );

        return;
      }

      isSaving.value = true;

      calculateFee();

      final installments =
          generateInstallments();

      // ================= CHECK OVERDUE =================

      bool hasOverdue = false;

      for (var i in installments) {

        if (i.dueDate.isNotEmpty) {

          try {

            final split =
                i.dueDate.split('/');

            final due =
                DateTime(
              int.parse(split[2]),
              int.parse(split[1]),
              int.parse(split[0]),
            );

            if (DateTime.now().isAfter(due)) {

              hasOverdue = true;
            }

          } catch (_) {}
        }
      }

      // ================= SAVE TO FIREBASE =================

      await _db
          .collection("students")
          .doc(
            selectedStudentId.value,
          )
          .update({

        "totalFee":
            finalFee.value,

        "discount":
            double.tryParse(
                  discountCtrl.text,
                ) ??
                0,

        "transportFee":
            double.tryParse(
                  transportCtrl.text,
                ) ??
                0,

        "hostelFee":
            double.tryParse(
                  hostelCtrl.text,
                ) ??
                0,

        "hasOverdue":
            hasOverdue,

        "installments":
            installments
                .map(
                  (e) => e.toMap(),
                )
                .toList(),

        "feeUpdatedAt":
            FieldValue.serverTimestamp(),
      });

      Get.snackbar(
        "Success",
        "Fee structure saved",
      );

    } catch (e) {

      Get.snackbar(
        "Error",
        e.toString(),
      );

    } finally {

      isSaving.value = false;
    }
  }

  // =========================================================
  // LOAD EXISTING STUDENT FEE
  // =========================================================

  Future<void> loadStudentFee(
    String studentId,
  ) async {

    try {

      final doc = await _db
          .collection("students")
          .doc(studentId)
          .get();

      if (!doc.exists) return;

      final data = doc.data()!;

      totalFeeCtrl.text =
          (data["totalFee"] ?? 0)
              .toString();

      discountCtrl.text =
          (data["discount"] ?? 0)
              .toString();

      transportCtrl.text =
          (data["transportFee"] ?? 0)
              .toString();

      hostelCtrl.text =
          (data["hostelFee"] ?? 0)
              .toString();

      final installments =
          (data["installments"] as List? ?? []);

      if (installments.isNotEmpty) {

        if (installments.length >= 1) {

          installment1Ctrl.text =
              installments[0]["amount"]
                  .toString();

          dueDate1.value =
              installments[0]["dueDate"] ??
                  '';
        }

        if (installments.length >= 2) {

          installment2Ctrl.text =
              installments[1]["amount"]
                  .toString();

          dueDate2.value =
              installments[1]["dueDate"] ??
                  '';
        }

        if (installments.length >= 3) {

          installment3Ctrl.text =
              installments[2]["amount"]
                  .toString();

          dueDate3.value =
              installments[2]["dueDate"] ??
                  '';
        }
      }

      calculateFee();

    } catch (e) {

      Get.snackbar(
        "Error",
        e.toString(),
      );
    }
  }

  // =========================================================
  // CLEAR ALL
  // =========================================================

  void clearAll() {

    totalFeeCtrl.clear();
    discountCtrl.clear();
    transportCtrl.clear();
    hostelCtrl.clear();

    installment1Ctrl.clear();
    installment2Ctrl.clear();
    installment3Ctrl.clear();

    dueDate1.value = '';
    dueDate2.value = '';
    dueDate3.value = '';

    finalFee.value = 0;
  }

  // =========================================================
  // DISPOSE
  // =========================================================

  @override
  void onClose() {

    totalFeeCtrl.dispose();
    discountCtrl.dispose();
    transportCtrl.dispose();
    hostelCtrl.dispose();

    installment1Ctrl.dispose();
    installment2Ctrl.dispose();
    installment3Ctrl.dispose();

    super.onClose();
  }
}