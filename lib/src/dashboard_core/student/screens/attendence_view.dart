import 'package:esc/src/dashboard_core/student/controller/student_attendence_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendenceView extends StatelessWidget {
  AttendenceView({super.key});

  /// ✅ Initialize ONCE (not inside build)
  final StudentAttendanceController controller =
      Get.put(StudentAttendanceController(), permanent: true);

  @override
  Widget build(BuildContext context) {
  

    return Scaffold(
      appBar: AppBar(
        title: Center(child: const Text("Attendance",
        style: TextStyle(fontWeight: FontWeight.bold),
        )),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),




      body:  Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Obx(() {
        final now = controller.currentMonth.value;
      
        return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 16),
              onPressed: controller.previousMonth,
            ),
            Text(
              "${_monthName(now.month)} ${now.year}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios, size: 16),
              onPressed: controller.nextMonth,
            ),
          ],
        ),
        Row(
          children: const [
            _LegendDot(color: Colors.green, label: "Present"),
            SizedBox(width: 8),
            _LegendDot(color: Colors.red, label: "Absent"),
          ],
        )
      ],
        );
      }),
      
            Obx(() {
        if (controller.isLoading.value) {
      return const Center(child: CircularProgressIndicator());
        }
      
        /// ✅ Use reactive month
        final now = controller.currentMonth.value;
        final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
      
        return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: daysInMonth,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemBuilder: (_, index) {
        int day = index + 1;
      
        String date =
            "${now.year}-${_two(now.month)}-${_two(day)}";
      
        String? status = controller.attendanceMap[date];
      
        Color color;
        if (status == "present") {
          color = Colors.green;
        } else if (status == "absent") {
          color = Colors.red;
        } else {
          color = Colors.grey.shade300;
        }
      
        return Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
          ),
          child: Text(
            "$day",
            style: const TextStyle(
              fontSize: 10,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      },
        );
      }),
      
            const SizedBox(height: 16),
      
            /// 📊 ATTENDANCE %
            Obx(() => Text(
                  "Attendance: ${controller.attendancePercentage.value.toStringAsFixed(0)}%",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                )),
      
            const SizedBox(height: 16),
      
            /// 💡 MOTIVATION
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "Consistency is the key to excellence! Keep it up.",
                style: TextStyle(fontSize: 12),
              ),
            )
          ],
        ),
      ),
    );
  }
}

/// 🔹 Legend
class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 10))
      ],
    );
  }
}

/// 🔹 Helpers
String _two(int n) => n.toString().padLeft(2, '0');

String _monthName(int m) {
  const months = [
    "", "January", "February", "March", "April", "May",
    "June", "July", "August", "September", "October", "November", "December"
  ];
  return months[m];
}