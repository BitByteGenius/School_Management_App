import 'package:esc/src/dashboard_core/admin/controller/Fees_controller/admin_fee_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeeCollectionScreen extends StatelessWidget {
  final c = Get.find<AdminFeeController>();

  final amount = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Collect Fee")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: amount,
              decoration: InputDecoration(labelText: "Enter Amount"),
            ),

            ElevatedButton(
              onPressed: () {
                c.addPayment({
                  "studentId": "demo",
                  "amount": double.parse(amount.text),
                  "paymentMode": "Cash",
                  "createdAt": DateTime.now(),
                });
              },
              child: Text("Collect"),
            )
          ],
        ),
      ),
    );
  }
}