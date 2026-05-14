import 'package:esc/src/dashboard_core/admin/controller/class_controller.dart';
import 'package:esc/src/dashboard_core/teachers/controller/home_works_controllers/home_work_controller.dart';
import 'package:esc/src/dashboard_core/teachers/controller/home_works_controllers/homework_file_pick_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';



class AssignHomeworkScreen extends StatelessWidget {
  AssignHomeworkScreen({super.key});

final HomeworkController controller =
    Get.find<HomeworkController>();

  final HomeworkFileController fileController =
    Get.find<HomeworkFileController>();

  final ClassController classController =
      Get.find<ClassController>();

  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  final RxnString selectedClass = RxnString();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isDesktop = width > 900;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        title: const Text("Assign Homework"),
        centerTitle: true,
      ),

      body: Center(
        child: Container(
          width: isDesktop ? 700 : double.infinity,
          padding: const EdgeInsets.all(20),

          child: Card(
            elevation: 3,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),

            child: Padding(
              padding: const EdgeInsets.all(20),

              child: SingleChildScrollView(
                child: Column(
                  children: [

                    /// TITLE

                    TextField(
                      controller: titleCtrl,

                      decoration: InputDecoration(
                        labelText: "Homework Title",

                        prefixIcon:
                            const Icon(Icons.title),

                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(14),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// DESCRIPTION

                    TextField(
                      controller: descCtrl,
                      maxLines: 5,

                      decoration: InputDecoration(
                        labelText: "Description",

                        alignLabelWithHint: true,

                        prefixIcon:
                            const Padding(
                          padding:
                              EdgeInsets.only(bottom: 80),
                          child: Icon(Icons.description),
                        ),

                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(14),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// CLASS

                    Obx(() {
                      return DropdownButtonFormField<String>(
                        initialValue: selectedClass.value,

                        decoration: InputDecoration(
                          labelText: "Select Class",

                          prefixIcon:
                              const Icon(Icons.class_),

                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(14),
                          ),
                        ),

                        items: classController.classes
                            .map(
                              (c) => DropdownMenuItem(
                                value: c.id,
                                child: Text(
                                  "${c.name} - ${c.section}",
                                ),
                              ),
                            )
                            .toList(),

                        onChanged: (value) {
                          selectedClass.value = value;
                        },
                      );
                    }),

                    const SizedBox(height: 20),

                    /// FILE PICKER

                    Container(
                      padding: const EdgeInsets.all(14),

                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,

                        borderRadius:
                            BorderRadius.circular(14),

                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                      ),

                      child: Row(
                        children: [

                          ElevatedButton.icon(
                            onPressed:
                                fileController.pickFile,

                            icon:
                                const Icon(Icons.upload),

                            label:
                                const Text("Choose File"),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child:Container(
  padding: const EdgeInsets.all(14),

  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(
      color: Colors.grey.shade300,
    ),
  ),

  child: Row(
    children: [

      /*ElevatedButton.icon(

        onPressed: () async {

          await fileController.pickFile();
        },

        icon: const Icon(
          Icons.attach_file,
        ),

        label: const Text(
          "Choose File",
        ),
      ),*/

      //const SizedBox(width: 12),

      Expanded(

        child: Obx(() {

          return Text(

            fileController
                    .fileName.value
                    .isEmpty

                ? "No file selected"

                : fileController
                    .fileName.value,

            maxLines: 1,

            overflow:
                TextOverflow.ellipsis,

            style: TextStyle(

              color: fileController
                      .fileName.value
                      .isEmpty

                  ? Colors.grey

                  : Colors.black,

              fontWeight:
                  FontWeight.w500,
            ),
          );
        }),
      ),
    ],
  ),
)
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// BUTTON

                    Obx(() {
                      return SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton(
                          onPressed:
                              controller.isLoading.value
                                  ? null
                                  : () async {
                                      if (selectedClass
                                              .value ==
                                          null) {
                                        Get.snackbar(
                                          "Error",
                                          "Select class",
                                        );

                                        return;
                                      }

                                      final result =
                                          await controller
                                              .assignHomework(
                                        title:
                                            titleCtrl.text,

                                        description:
                                            descCtrl.text,

                                        classId:
                                            selectedClass
                                                .value!,

                                        dueDate:
                                            DateTime.now()
                                                .add(
                                          const Duration(
                                            days: 7,
                                          ),
                                        ),
                                      );

                                      if (result != null) {
                                        titleCtrl.clear();
descCtrl.clear();

selectedClass.value = null;

fileController.clearFile();

Get.back();
                                      }
                                    },

                          style:
                              ElevatedButton.styleFrom(
                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(
                                14,
                              ),
                            ),
                          ),

                          child:
                              controller.isLoading.value
                                  ? const CircularProgressIndicator(
                                      color:
                                          Colors.white,
                                    )
                                  : const Text(
                                      "Assign Homework",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}