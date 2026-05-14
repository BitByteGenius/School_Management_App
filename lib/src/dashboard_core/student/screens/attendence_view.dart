/// =======================================================
/// STUDENT ATTENDANCE SCREEN
/// MONTHLY CALENDAR + PERIOD WISE
/// =======================================================
library;

import 'package:esc/src/dashboard_core/common_widgets/dashboard_back_wrapper.dart';
import 'package:esc/src/dashboard_core/student/controller/student_attendence_controller.dart';
import 'package:esc/src/features/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class StudentAttendanceScreen extends StatelessWidget {
  StudentAttendanceScreen({super.key});

  final c = Get.put(StudentAttendanceController());
  final authController = Get.find<AuthController>();


  @override
  Widget build(BuildContext context) {
    return DashboardBackWrapper(
      child: Scaffold(
        appBar: AppBar(title: Center(child: Text("My Attendance", style: TextStyle(fontWeight: FontWeight.bold),))),
        backgroundColor: const Color(0xffF4F7FC),
      
        body: SafeArea(
          child: Obx(() {
      
            if (c.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
      
            return Column(
              children: [
      
                /// ================= HEADER =================
      
                //_header(),
      
                /// ================= STATS =================
      
                _statsSection(),
      
                /// ================= MONTH BAR =================
      
                _monthBar(),
      
                /// ================= CALENDAR =================
      
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
      
                    child: Column(
                      children: [
      
                        _calendar(),
      
                        const SizedBox(height: 20),
      
                        /// ================= SELECTED DATE =================
      
                        _selectedDateTitle(),
      
                        const SizedBox(height: 14),
      
                        _attendanceList(),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}

/// =======================================================
/// HEADER
/// =======================================================

/*Widget _header() {

  final c = Get.find<StudentAttendanceController>();

  return Container(
    width: double.infinity,

    padding: const EdgeInsets.all(22),

    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color(0xff3949AB),
          Color(0xff5C6BC0),
        ],
      ),

      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(30),
        bottomRight: Radius.circular(30),
      ),
    ),

    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        const Text(
          "My Attendance",

          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          c.studentName.value,

          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          c.className.value,

          style: const TextStyle(
            color: Colors.white70,
            fontSize: 15,
          ),
        ),
      ],
    ),
  );
}*/

/// =======================================================
/// STATS
/// =======================================================

Widget _statsSection() {

  final c = Get.find<StudentAttendanceController>();

  return Padding(
    padding: const EdgeInsets.all(16),

    child: Row(
      children: [

        Expanded(
          child: _statCard(
            title: "Present",
            value: c.totalPresent.value.toString(),
            color: Colors.green,
            icon: Icons.check_circle,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: _statCard(
            title: "Absent",
            value: c.totalAbsent.value.toString(),
            color: Colors.red,
            icon: Icons.cancel,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: _statCard(
            title: "Percent",
            value:
                "${c.attendancePercentage.toStringAsFixed(1)}%",
            color: Colors.indigo,
            icon: Icons.bar_chart,
          ),
        ),
      ],
    ),
  );
}

Widget _statCard({
  required String title,
  required String value,
  required Color color,
  required IconData icon,
}) {

  return Container(
    height: 120,

    padding: const EdgeInsets.all(16),

    decoration: BoxDecoration(
      color: color,

      borderRadius: BorderRadius.circular(22),
    ),

    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Icon(
          icon,
          color: Colors.white,
        ),

        const Spacer(),

        Text(
          value,

          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        Text(
          title,

          style: const TextStyle(
            color: Colors.white70,
          ),
        ),
      ],
    ),
  );
}

/// =======================================================
/// MONTH BAR
/// =======================================================

Widget _monthBar() {

  final c = Get.find<StudentAttendanceController>();

  return Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: 16,
    ),

    child: Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,

      children: [

        IconButton(
          onPressed: c.previousMonth,

          icon: const Icon(
            Icons.arrow_back_ios,
          ),
        ),

        Obx(() => Text(
              DateFormat(
                'MMMM yyyy',
              ).format(
                c.currentMonth.value,
              ),

              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            )),

        IconButton(
          onPressed: c.nextMonth,

          icon: const Icon(
            Icons.arrow_forward_ios,
          ),
        ),
      ],
    ),
  );
}

/// =======================================================
/// CALENDAR
/// =======================================================

Widget _calendar() {

  final c = Get.find<StudentAttendanceController>();

  final now = c.currentMonth.value;

  final daysInMonth =
      DateTime(now.year, now.month + 1, 0).day;

  return Container(
    padding: const EdgeInsets.all(16),

    decoration: BoxDecoration(
      color: Colors.white,

      borderRadius: BorderRadius.circular(24),

      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.04),
          blurRadius: 10,
        ),
      ],
    ),

    child: GridView.builder(
      shrinkWrap: true,

      physics: const NeverScrollableScrollPhysics(),

      itemCount: daysInMonth,

      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),

      itemBuilder: (_, i) {

        final day = i + 1;

        final date = DateTime(
          now.year,
          now.month,
          day,
        );

        final status =
            c.getAttendanceStatus(date);

        Color bg = Colors.grey.shade100;

        Color text = Colors.black;

        if (status == "present") {
          bg = Colors.green;
          text = Colors.white;
        }

        if (status == "absent") {
          bg = Colors.red;
          text = Colors.white;
        }

        final selected =
            c.selectedDate.value.day == day &&
                c.selectedDate.value.month ==
                    now.month;

        return GestureDetector(
          onTap: () {
            c.selectDate(date);
          },

          child: AnimatedContainer(
            duration:
                const Duration(milliseconds: 200),

            decoration: BoxDecoration(
              color: bg,

              borderRadius:
                  BorderRadius.circular(16),

              border: selected
                  ? Border.all(
                      color: Colors.indigo,
                      width: 3,
                    )
                  : null,
            ),

            child: Center(
              child: Text(
                day.toString(),

                style: TextStyle(
                  color: text,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}

/// =======================================================
/// SELECTED DATE TITLE
/// =======================================================

Widget _selectedDateTitle() {

  final c = Get.find<StudentAttendanceController>();

  return Obx(() => Align(
        alignment: Alignment.centerLeft,

        child: Text(
          "Attendance - ${DateFormat('dd MMM yyyy').format(c.selectedDate.value)}",

          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ));
}

/// =======================================================
/// ATTENDANCE LIST
/// =======================================================

Widget _attendanceList() {

  final c = Get.find<StudentAttendanceController>();

  return Obx(() {

    final records =
        c.selectedDateAttendance;

    if (records.isEmpty) {

      return Container(
        width: double.infinity,

        padding: const EdgeInsets.all(30),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius:
              BorderRadius.circular(24),
        ),

        child: const Center(
          child: Text(
            "No attendance found",
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,

      physics:
          const NeverScrollableScrollPhysics(),

      itemCount: records.length,

      itemBuilder: (_, i) {

        final a = records[i];

        final present =
            a['status'] == "present";

        return Container(
          margin: const EdgeInsets.only(
            bottom: 14,
          ),

          padding: const EdgeInsets.all(16),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius:
                BorderRadius.circular(22),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 10,
              ),
            ],
          ),

          child: Row(
            children: [

              Container(
                height: 55,
                width: 55,

                decoration: BoxDecoration(
                  color: present
                      ? Colors.green.withOpacity(0.1)
                      : Colors.red.withOpacity(0.1),

                  shape: BoxShape.circle,
                ),

                child: Icon(
                  present
                      ? Icons.check
                      : Icons.close,

                  color: present
                      ? Colors.green
                      : Colors.red,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Text(
                      a['subject'] ?? "",

                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      "Period : ${a['period']}",
                    ),

                    Text(
                      "Teacher : ${a['teacherName']}",
                    ),
                  ],
                ),
              ),

              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),

                decoration: BoxDecoration(
                  color: present
                      ? Colors.green
                      : Colors.red,

                  borderRadius:
                      BorderRadius.circular(30),
                ),

                child: Text(
                  present
                      ? "Present"
                      : "Absent",

                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  });
}