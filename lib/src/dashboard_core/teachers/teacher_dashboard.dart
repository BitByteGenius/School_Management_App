import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:esc/src/dashboard_core/teachers/controller/teacher_dashboard_controller.dart';
import 'package:esc/src/features/authentication/screens/login/login_screen.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';


class TeacherDashboardScreen extends StatelessWidget {
  final c = Get.put(TeacherDashboardController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.surface,

      body: SafeArea(
        child: Obx(() {
          if (c.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// 🔹 HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(() => Text(
                     "Hello, ${c.teacherName.value} 👋",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      )),
                    IconButton(
                  onPressed: () {
                    Get.to(() => LoginScreen());
                  }, // =>context.read<AuthProvider>().logout(),
                  icon: const Icon(Icons.logout, color: Colors.black),
                ),
                  ],
                ),

                SizedBox(height: 20),

                /// 🔹 HERO CARD
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xff2E3192), Color(0xff1BFFFF)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Your schedule is",
                          style: TextStyle(color: Colors.white70)),
                      Text("60% complete",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold)),

                      SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _statBox("${c.assignedClasses}", "Classes"),
                          _statBox("${c.activeHomeworks}", "Pending"),
                          _statBox("${c.todayClasses.length}", "Students"),
                        ],
                      )
                    ],
                  ),
                ),

                SizedBox(height: 20),

                /// 🔹 QUICK ACTIONS
                Text("Quick Command Central",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

                SizedBox(height: 10),

                GridView.count(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  children: [
                    _actionCard(Icons.check, "Mark Attendance"),
                    _actionCard(Icons.upload, "Upload Homework"),
                    _actionCard(Icons.campaign, "Send Notice"),
                    _actionCard(Icons.people, "View Students"),
                  ],
                ),

                SizedBox(height: 20),

                /// 🔹 MY CLASSES
                Text("My Classes",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

                SizedBox(height: 10),

                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: c.todayClasses.length,
                  itemBuilder: (_, i) {
                    final cls = c.todayClasses[i];

                    return Container(
                      margin: EdgeInsets.only(bottom: 10),
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                          child: Text(cls['class_name'] ?? ""),
                         ),

                          SizedBox(width: 10),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Class ${cls['class_name']} - ${cls['section']}",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text("Subject: ${cls['subject_id']}"),
                              ],
                            ),
                          ),

                          Icon(Icons.arrow_forward_ios, size: 16)
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _statBox(String value, String label) {
    return Column(
      children: [
        Text(value,
            style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(color: Colors.white70)),
      ],
    );
  }

  Widget _actionCard(IconData icon, String title) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 30, color: Colors.blue),
          SizedBox(height: 10),
          Text(title),
        ],
      ),
    );
  }
}