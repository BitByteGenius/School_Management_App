import 'package:esc/src/dashboard_core/common_widgets/performance_card.dart';
import 'package:esc/src/dashboard_core/teachers/controller/teacher_student_attendence_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class TeacherAttendanceScreen extends StatelessWidget {
  final c = Get.put(TeacherAttendanceController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F6FA),
      bottomNavigationBar: _submitButton(),
      body: SafeArea(
        child: Stack(
          children: [
            /// MAIN UI
            Obx(() {
              if (c.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(),
                    _classSelector(),
                    _statsSection(),
                    _attendanceList(),
                    PerformanceCard(
                      title: "Monthly Attendance",
                      subtitle: "View or download monthly attendance report",
                      onViewPressed: () {
                        // optional preview
                      },
                      onDownloadPressed: () {
                        if (!c.isPdfLoading.value) {
                          c.generateMonthlyPdf(c.selectedClassId.value);
                        }
                      },
                    ),
                  ],
                ),
              );
            }),

            /// 🔥 LOADER OVERLAY
            /*Obx(() {
              if (!c.isPdfLoading.value) return SizedBox();

              return Container(
                color: Colors.black.withOpacity(0.4),
                child: Center(
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 10),
                        Text("Generating PDF..."),
                      ],
                    ),
                  ),
                ),
              );
            }),*/
          ],
        ),
      ),
    );
  }
}

Widget _header() {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Attendance",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        SizedBox(height: 5),
        Text(
          DateFormat('MMMM dd, yyyy').format(DateTime.now()),
          style: TextStyle(fontSize: 20, color: Colors.indigo),
        ),
      ],
    ),
  );
}

Widget _classSelector() {
  final c = Get.find<TeacherAttendanceController>();

  return Obx(() => Container(
        margin: EdgeInsets.symmetric(horizontal: 16),
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: c.classes.map((cls) {
            bool isSelected = cls['id'] == c.selectedClassId.value;

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  c.selectedClassId.value = cls['id'];
                  c.fetchStudents();
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Center(child: Text(cls['name'])),
                ),
              ),
            );
          }).toList(),
        ),
      ));
}

Widget _statsSection() {
  final c = Get.find<TeacherAttendanceController>();

  return Obx(() => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _bigCard("Total Students", c.total, Colors.indigo),
                SizedBox(width: 10),
                _bigCard("Present", c.present, Colors.teal),
                SizedBox(width: 10),
                _bigCard("Absent Today", c.absent, Colors.red),
              ],
            ),
          ],
        ),
      ));
}

Widget _bigCard(String title, int value, Color color) {
  return Expanded(
    child: Container(
      height: 120,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value.toString(),
              style: TextStyle(fontSize: 26, color: Colors.white)),
          Spacer(),
          Text(title, style: TextStyle(color: Colors.white70)),
        ],
      ),
    ),
  );
}

Widget _attendanceList() {
  final c = Get.find<TeacherAttendanceController>();

  return Container(
    margin: EdgeInsets.all(16),
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      children: [
        TextField(
          onChanged: c.search,
          decoration: InputDecoration(
            hintText: "Search roll or name...",
            prefixIcon: Icon(Icons.search),
            filled: true,
            fillColor: Colors.grey.shade100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        SizedBox(height: 10),
        Obx(() => ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: c.filteredStudents.length,
              itemBuilder: (_, i) {
                final s = c.filteredStudents[i];

                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: s['image'] != null && s['image'] != ""
                        ? NetworkImage(s['image'])
                        : null,
                    child: s['image'] == null || s['image'] == ""
                        ? Icon(Icons.person)
                        : null,
                  ),
                  title: Text(s['name']),
                  subtitle: Text("ID: ${s['rollNo']}"),
                  trailing: _attendanceSwitch(s['id']), // ✅ HERE
                );
              },
            )),
      ],
    ),
  );
}

Widget _attendanceSwitch(String id) {
  final c = Get.find<TeacherAttendanceController>();

  return Obx(() {
    final status = c.attendanceStatus[id] ?? "absent";
    final isPresent = status == "present";

    return Container(
      width: 110,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Stack(
        children: [
          /// Animated selector
          AnimatedAlign(
            duration: Duration(milliseconds: 250),
            alignment: isPresent ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: 55,
              margin: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: isPresent ? Colors.green : Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),

          /// Labels
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => c.markAbsent(id),
                  child: Center(
                    child: Text(
                      "A",
                      style: TextStyle(
                        color: !isPresent ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => c.markPresent(id),
                  child: Center(
                    child: Text(
                      "P",
                      style: TextStyle(
                        color: isPresent ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  });
}

Widget _submitButton() {
  return Padding(
    padding: EdgeInsets.all(16),
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 16),
        shape: StadiumBorder(),
      ),
      onPressed: () {
        // call submit
      },
      child: Text("Submit Attendance"),
    ),
  );
}
