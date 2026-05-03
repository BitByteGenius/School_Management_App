import 'package:esc/src/dashboard_core/admin/controller/teacher_controller/teacher_attendence_report_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TeacherMonthlyReportScreen extends StatelessWidget {
  final controller = Get.put(TeacherReportController());

  TeacherMonthlyReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.fetchMonthlyReport();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Monthly Attendance Report"),
      ),

      body: Column(
        children: [

          /// 📅 MONTH SELECTOR
          ListTile(
            title: Obx(() => Text(
                "Month: ${controller.selectedMonth.value.month}-${controller.selectedMonth.value.year}")),
            trailing: IconButton(
              icon: const Icon(Icons.calendar_today),
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: controller.selectedMonth.value,
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now(),
                );

                if (picked != null) {
                  controller.selectedMonth.value = picked;
                  controller.fetchMonthlyReport();
                }
              },
            ),
          ),

          const Divider(),

          /// 📊 REPORT LIST
          Expanded(
            child: Obx(() {
              if (controller.report.isEmpty) {
                return const Center(child: Text("No Data"));
              }

              return ListView.builder(
                itemCount: controller.report.length,
                itemBuilder: (_, i) {
                  final r = controller.report[i];

                  return Card(
                    margin: const EdgeInsets.all(10),
                    child: ListTile(
                      title: Text(r['name']),
                      subtitle: Text(
                          "Present: ${r['present']} | Absent: ${r['absent']}"),
                      trailing: Text(
                        "${r['percentage'].toStringAsFixed(0)}%",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}