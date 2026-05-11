import 'package:cached_network_image/cached_network_image.dart';
import 'package:esc/src/dashboard_core/student/screens/homeWork/widget/view_pdf_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../controller/student_homework_controller.dart';

class StudentHomeworkScreen extends StatelessWidget {
  StudentHomeworkScreen({super.key});

  final controller =
      Get.put(StudentHomeworkController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("My Homework"),
        centerTitle: true,
      ),

      body: Obx(() {

        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.homeworks.isEmpty) {
          return const Center(
            child: Text(
              "No Homework Available",
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.loadStudentHomework,

          child: ListView.builder(
            padding: const EdgeInsets.all(16),

            itemCount: controller.homeworks.length,

            itemBuilder: (_, index) {

              final hw =
                  controller.homeworks[index];

              final dueDate =
                  hw['dueDate']?.toDate();

              return Container(
                margin:
                    const EdgeInsets.only(bottom: 16),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(20),

                  boxShadow: [
                    BoxShadow(
                      blurRadius: 8,
                      color:
                          Colors.black.withOpacity(0.05),
                    ),
                  ],
                ),

                child: Padding(
                  padding: const EdgeInsets.all(18),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      /// TITLE

                      Row(
                        children: [

                          CircleAvatar(
                            backgroundColor:
                                Colors.blue.shade50,

                            child: const Icon(
                              Icons.menu_book,
                              color: Colors.blue,
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: Text(
                              hw['title'] ?? "",

                              style:
                                  const TextStyle(
                                fontSize: 18,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      Text(
                        hw['description'] ?? "",
                        style: TextStyle(
                          height: 1.5,
                          color: Colors.grey.shade700,
                        ),
                      ),

                      const SizedBox(height: 18),

                      Wrap(
                        spacing: 10,
                        runSpacing: 10,

                        children: [

                          _chip(
                            Icons.person,
                            hw['teacherName'] ??
                                "Teacher",
                          ),

                          if (dueDate != null)
                            _chip(
                              Icons.calendar_month,
                              DateFormat(
                                'dd MMM yyyy',
                              ).format(dueDate),
                            ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      /// IMAGE

                      if (hw['fileType'] == "image")
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(16),

                          child: CachedNetworkImage(
                            imageUrl:
                                hw['fileUrl'] ?? "",

                            height: 220,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                      /// PDF

                      if (hw['fileType'] == "pdf")
                        SizedBox(
                          width: double.infinity,

                          child: ElevatedButton.icon(
                            onPressed: () {
                              Get.to(
                                () => ViewPdfScreen(
                                  url:
                                      hw['fileUrl'],
                                ),
                              );
                            },

                            icon: const Icon(
                              Icons.picture_as_pdf,
                            ),

                            label:
                                const Text("View PDF"),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }

  Widget _chip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),

      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(30),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(icon, size: 16),

          const SizedBox(width: 6),

          Text(text),
        ],
      ),
    );
  }
}