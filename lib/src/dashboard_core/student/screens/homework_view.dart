import 'package:esc/src/dashboard_core/student/controller/student_homework_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class StudentHomeworkScreen extends StatelessWidget {
  final String classId;

  StudentHomeworkScreen({super.key, required this.classId});

  final controller = Get.put(StudentHomeworkController());

  @override
  Widget build(BuildContext context) {
    controller.fetchHomework(classId);

    return Scaffold(
      appBar: AppBar(title: const Text("My Homework")),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.homeworkList.isEmpty) {
          return const Center(child: Text("No homework assigned"));
        }

        return ListView.builder(
          itemCount: controller.homeworkList.length,
          itemBuilder: (context, index) {
            final hw = controller.homeworkList[index];

            final fileUrl = hw["fileUrl"];
            final fileType = hw["fileType"];

            return Card(
              margin: const EdgeInsets.all(10),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// TITLE
                    Text(
                      hw["title"] ?? "",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    /// DESCRIPTION
                    Text(hw["description"] ?? ""),

                    const SizedBox(height: 10),

                    /// FILE SECTION
                    if (fileUrl != null && fileUrl.toString().isNotEmpty)
                      ElevatedButton.icon(
                        onPressed: () async {
                          final uri = Uri.parse(fileUrl);

                          if (await canLaunchUrl(uri)) {
                            await launchUrl(
                              uri,
                              mode: LaunchMode.externalApplication,
                            );
                          }
                        },
                        icon: Icon(
                          fileType == "pdf"
                              ? Icons.picture_as_pdf
                              : Icons.image,
                        ),
                        label: Text(
                          fileType == "pdf"
                              ? "Open PDF"
                              : "View Image",
                        ),
                      )
                    else
                      const Text(
                        "No attachment",
                        style: TextStyle(color: Colors.grey),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}