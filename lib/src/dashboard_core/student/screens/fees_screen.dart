import 'package:esc/src/dashboard_core/student/controller/student_fee_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentFeeScreen extends StatelessWidget {
  final c = Get.put(StudentFeeController());

  @override
  Widget build(BuildContext context) {
    c.loadStudentFees("student1");

    return Scaffold(
      appBar: AppBar(title: Text("My Fees")),
      body: Obx(() {
        return ListView.builder(
          itemCount: c.studentFees.length,
          itemBuilder: (context, index) {
            final fee = c.studentFees[index].data();
            return Card(
              child: ListTile(
                title: Text("Total: ${fee['totalFee']}"),
                subtitle: Text("Due: ${fee['dueAmount']}"),
                trailing: Text(fee['paymentStatus']),
              ),
            );
          },
        );
      }),
    );
  }
}