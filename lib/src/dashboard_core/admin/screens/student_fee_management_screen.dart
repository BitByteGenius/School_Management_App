import 'package:esc/src/dashboard_core/admin/controller/class_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/student_controller/add_student_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/student_fee_setup_controller.dart';

class StudentFeeSetupSection extends StatelessWidget {
  StudentFeeSetupSection({super.key});

  final controller =
      Get.put(StudentFeeSetupController());

  final classController =
      Get.find<ClassController>();

  final studentController =
      Get.find<StudentController>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 700;

    return Scaffold(
      appBar: AppBar(
        title: Center(child: const Text("Student Fee Management", style: TextStyle(fontWeight: FontWeight.bold),)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
      
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 1100,
            ),
      
            child: Container(
              padding: const EdgeInsets.all(22),
      
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(28),
      
                boxShadow: [
                  BoxShadow(
                    color:
                        Colors.black.withOpacity(0.05),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
      
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
      
                children: [
      
                  /// ================= HEADER =================
      
                  Row(
                    children: [
      
                      Container(
                        padding:
                            const EdgeInsets.all(12),
      
                        decoration: BoxDecoration(
                          color:
                              Colors.blue.shade50,
                          borderRadius:
                              BorderRadius.circular(
                            16,
                          ),
                        ),
      
                        child: Icon(
                          Icons.payments_rounded,
                          color:
                              Colors.blue.shade700,
                        ),
                      ),
      
                      const SizedBox(width: 14),
      
                      const Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
      
                          children: [
      
                            
      
                            SizedBox(height: 4),
      
                            Text(
                              "Manage student fee structure, installments & dues",
      
                              style: TextStyle(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
      
                  const SizedBox(height: 30),
      
                  /// ================= CLASS + STUDENT =================
      
                  isMobile
                      ? Column(
                          children: [
      
                            _classDropdown(),
      
                            const SizedBox(height: 14),
      
                            _studentDropdown(),
                          ],
                        )
      
                      : Row(
                          children: [
      
                            Expanded(
                              child:
                                  _classDropdown(),
                            ),
      
                            const SizedBox(width: 16),
      
                            Expanded(
                              child:
                                  _studentDropdown(),
                            ),
                          ],
                        ),
      
                  const SizedBox(height: 28),
      
                  /// ================= FEES SECTION =================
      
                  const Text(
                    "Fee Details",
      
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
      
                  const SizedBox(height: 18),
      
                  isMobile
      
                      ? Column(
                          children: [
      
                            _field(
                              controller
                                  .totalFeeCtrl,
                              "Academic Fee",
                              Icons.school,
                            ),
      
                            _field(
                              controller
                                  .transportCtrl,
                              "Transport Fee",
                              Icons.directions_bus,
                            ),
      
                            _field(
                              controller
                                  .hostelCtrl,
                              "Hostel Fee",
                              Icons.home_work_rounded,
                            ),
      
                            _field(
                              controller
                                  .discountCtrl,
                              "Discount",
                              Icons.discount,
                            ),
                          ],
                        )
      
                      : Column(
                          children: [
      
                            Row(
                              children: [
      
                                Expanded(
                                  child: _field(
                                    controller
                                        .totalFeeCtrl,
                                    "Academic Fee",
                                    Icons.school,
                                  ),
                                ),
      
                                const SizedBox(
                                    width: 14),
      
                                Expanded(
                                  child: _field(
                                    controller
                                        .transportCtrl,
                                    "Transport Fee",
                                    Icons
                                        .directions_bus,
                                  ),
                                ),
                              ],
                            ),
      
                            Row(
                              children: [
      
                                Expanded(
                                  child: _field(
                                    controller
                                        .hostelCtrl,
                                    "Hostel Fee",
                                    Icons
                                        .home_work_rounded,
                                  ),
                                ),
      
                                const SizedBox(
                                    width: 14),
      
                                Expanded(
                                  child: _field(
                                    controller
                                        .discountCtrl,
                                    "Discount",
                                    Icons.discount,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
      
                  const SizedBox(height: 30),
      
                  /// ================= INSTALLMENTS =================
      
                  Row(
                    children: [
      
                      Icon(
                        Icons.calendar_month,
                        color:
                            Colors.orange.shade700,
                      ),
      
                      const SizedBox(width: 10),
      
                      const Text(
                        "Installments",
      
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
      
                  const SizedBox(height: 18),
      
                  _installmentCard(
                    context,
                    title: "Installment 1",
                    amountCtrl:
                        controller.installment1Ctrl,
                    dueDate:
                        controller.dueDate1.value,
                    onPick: () => _pickDate(
                      context,
                      controller.dueDate1,
                    ),
                  ),
      
                  _installmentCard(
                    context,
                    title: "Installment 2",
                    amountCtrl:
                        controller.installment2Ctrl,
                    dueDate:
                        controller.dueDate2.value,
                    onPick: () => _pickDate(
                      context,
                      controller.dueDate2,
                    ),
                  ),
      
                  _installmentCard(
                    context,
                    title: "Installment 3",
                    amountCtrl:
                        controller.installment3Ctrl,
                    dueDate:
                        controller.dueDate3.value,
                    onPick: () => _pickDate(
                      context,
                      controller.dueDate3,
                    ),
                  ),
      
                  const SizedBox(height: 30),
      
                  /// ================= FINAL SUMMARY =================
      
                  Obx(() {
      
                    controller.calculateFee();
      
                    return Container(
                      width: double.infinity,
      
                      padding:
                          const EdgeInsets.all(24),
      
                      decoration: BoxDecoration(
                        gradient:
                            LinearGradient(
                          colors: [
                            Colors.green.shade400,
                            Colors.green.shade700,
                          ],
                        ),
      
                        borderRadius:
                            BorderRadius.circular(
                          22,
                        ),
                      ),
      
                      child: Column(
                        children: [
      
                          const Text(
                            "Final Payable Fee",
      
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
      
                          const SizedBox(height: 10),
      
                          Text(
                            "₹ ${controller.finalFee.value.toStringAsFixed(0)}",
      
                            style: const TextStyle(
                              fontSize: 34,
                              fontWeight:
                                  FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
      
                  const SizedBox(height: 30),
      
                  /// ================= SAVE =================
      
                  SizedBox(
                    width: double.infinity,
                    height: 56,
      
                    child: ElevatedButton.icon(
      
                      onPressed: () {
                        controller.saveFeeSetup();
                      },
      
                      icon: const Icon(
                        Icons.save,
                      ),
      
                      label: const Text(
                        "Save Fee Structure",
      
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
      
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.blue.shade700,
      
                        foregroundColor:
                            Colors.white,
      
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                            18,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// ================= CLASS DROPDOWN =================

  Widget _classDropdown() {
    return Obx(() {
      return DropdownButtonFormField<String>(

        value:
            controller.selectedClassId.value
                    .isEmpty
                ? null
                : controller
                    .selectedClassId.value,

        items:
            classController.classes.map((c) {

          return DropdownMenuItem(
            value: c.id,

            child: Text(
              "${c.name}-${c.section}",
            ),
          );
        }).toList(),

        onChanged: (v) {
          controller.selectedClassId.value =
              v ?? '';

          controller.fetchStudentsByClass(
            v ?? '',
          );
        },

        decoration: _inputDecoration(
          "Select Class",
          Icons.class_,
        ),
      );
    });
  }

  /// ================= STUDENT DROPDOWN =================

  Widget _studentDropdown() {
    return Obx(() {
      return DropdownButtonFormField<String>(

        value:
            controller.selectedStudentId.value
                    .isEmpty
                ? null
                : controller
                    .selectedStudentId.value,

        items: controller.classStudents
            .map((s) {
          return DropdownMenuItem(
            value: s.id,
            child: Text(s.fullName),
          );
        }).toList(),

        onChanged: (v) async {
  controller.selectedClassId.value = v ?? '';

  await controller.fetchStudentsByClass(
    controller.selectedClassId.value,
  );
},

        decoration: _inputDecoration(
          "Select Student",
          Icons.person,
        ),
      );
    });
  }

  /// ================= TEXT FIELD =================

  Widget _field(
    TextEditingController c,
    String label,
    IconData icon,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 16),

      child: TextField(
        controller: c,

        keyboardType:
            TextInputType.number,

        decoration: _inputDecoration(
          label,
          icon,
        ),
      ),
    );
  }

  /// ================= INSTALLMENT CARD =================

  Widget _installmentCard(
    BuildContext context, {

    required String title,
    required TextEditingController amountCtrl,
    required String dueDate,
    required VoidCallback onPick,

  }) {

    return Container(
      margin:
          const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.grey.shade50,

        borderRadius:
            BorderRadius.circular(20),

        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),

      child: Column(
        children: [

          Row(
            children: [

              Text(
                title,

                style: const TextStyle(
                  fontWeight:
                      FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const Spacer(),

              InkWell(
                onTap: onPick,

                borderRadius:
                    BorderRadius.circular(
                  12,
                ),

                child: Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),

                  decoration: BoxDecoration(
                    color:
                        Colors.blue.shade50,

                    borderRadius:
                        BorderRadius.circular(
                      12,
                    ),
                  ),

                  child: Text(
                    dueDate.isEmpty
                        ? "Pick Due Date"
                        : dueDate,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          _field(
            amountCtrl,
            "Amount",
            Icons.currency_rupee,
          ),
        ],
      ),
    );
  }

  /// ================= COMMON INPUT =================

  InputDecoration _inputDecoration(
    String label,
    IconData icon,
  ) {
    return InputDecoration(
      labelText: label,

      prefixIcon: Icon(icon),

      filled: true,
      fillColor: Colors.grey.shade100,

      border: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(16),

        borderSide: BorderSide(
          color: Colors.grey.shade300,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(16),

        borderSide: BorderSide(
          color: Colors.blue.shade700,
          width: 1.5,
        ),
      ),
    );
  }

  /// ================= DATE PICKER =================

  Future<void> _pickDate(
    BuildContext context,
    RxString target,
  ) async {

    final picked = await showDatePicker(

      context: context,

      initialDate: DateTime.now(),

      firstDate: DateTime.now(),

      lastDate: DateTime(2100),
    );

    if (picked != null) {

      target.value =
          "${picked.day}/${picked.month}/${picked.year}";
    }
  }
}