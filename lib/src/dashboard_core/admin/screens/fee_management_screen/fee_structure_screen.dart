import 'package:esc/src/dashboard_core/admin/controller/Fees_controller/admin_fee_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeeStructureScreen extends StatelessWidget {
  final c = Get.find<AdminFeeController>();

  final classId = TextEditingController();
  final tuition = TextEditingController();
  final exam = TextEditingController();
  final transport = TextEditingController();
  final hostel = TextEditingController();
  final library = TextEditingController();
  final admission = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Fee Structure")),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          TextField(controller: classId, decoration: InputDecoration(labelText: "Class ID")),
          TextField(controller: tuition, decoration: InputDecoration(labelText: "Tuition Fee")),
          TextField(controller: exam, decoration: InputDecoration(labelText: "Exam Fee")),
          TextField(controller: transport, decoration: InputDecoration(labelText: "Transport Fee")),
          TextField(controller: hostel, decoration: InputDecoration(labelText: "Hostel Fee")),
          TextField(controller: library, decoration: InputDecoration(labelText: "Library Fee")),
          TextField(controller: admission, decoration: InputDecoration(labelText: "Admission Fee")),

          SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              c.createFeeStructure({
                "classId": classId.text,
                "tuitionFee": double.parse(tuition.text),
                "examFee": double.parse(exam.text),
                "transportFee": double.parse(transport.text),
                "hostelFee": double.parse(hostel.text),
                "libraryFee": double.parse(library.text),
                "admissionFee": double.parse(admission.text),
                "planType": "monthly",
              });
            },
            child: Text("Save"),
          )
        ],
      ),
    );
  }
}