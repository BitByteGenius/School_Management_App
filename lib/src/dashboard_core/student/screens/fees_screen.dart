import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/student/controller/student_fee_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class StudentFeeScreen extends StatelessWidget {

  final String studentId;

  StudentFeeScreen({
    super.key,
    required this.studentId,
  });

  final c = Get.put(StudentFeeController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("My Fees"),
      ),

      body: StreamBuilder<QuerySnapshot>(

        stream: c.getStudentFees(studentId),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final fees = snapshot.data!.docs;

          return ListView.builder(

            itemCount: fees.length,

            itemBuilder: (_, index) {

              final data =
                  fees[index].data()
                      as Map<String, dynamic>;

              return Card(

                margin: const EdgeInsets.all(12),

                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Text(
                        "Total Fee : ₹${data['totalFee']}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "Paid : ₹${data['paidAmount']}",
                      ),

                      Text(
                        "Due : ₹${data['dueAmount']}",
                      ),

                      Text(
                        "Fine : ₹${data['fineAmount']}",
                      ),

                      const SizedBox(height: 10),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),

                        decoration: BoxDecoration(
                          color: data['paymentStatus']
                                      ==
                                  "Paid"
                              ? Colors.green
                              : Colors.red,

                          borderRadius:
                              BorderRadius.circular(12),
                        ),

                        child: Text(
                          data['paymentStatus'],
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}