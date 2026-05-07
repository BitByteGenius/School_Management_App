import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/controller/class_promotion_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ClassPromotionScreen extends StatelessWidget {
  ClassPromotionScreen({super.key});

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  final controller = Get.put(
    ClassPromotionController(),
  );

  /// FETCH NEXT CLASSES FROM FIREBASE
Stream<QuerySnapshot<Map<String, dynamic>>> getAllClasses() {
  return _db.collection('classes').snapshots();
}


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.white,

        title: const Text(
          "Class Management",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: StreamBuilder<
          QuerySnapshot<Map<String, dynamic>>>(
        stream: controller.getClasses(),

        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("No Classes Found"),
            );
          }

          final classes = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: classes.length,

            itemBuilder: (context, index) {
              final data = classes[index].data();

              final classId = classes[index].id;

              final className =
                  "${data['name']}-${data['section']}";

              return Container(
                margin:
                    const EdgeInsets.only(bottom: 16),

                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(22),

                  boxShadow: [
                    BoxShadow(
                      color:
                          Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),

                child: width < 700
                    ? _mobileCard(
                        context,
                        classId,
                        className,
                      )
                    : _desktopCard(
                        context,
                        classId,
                        className,
                      ),
              );
            },
          );
        },
      ),
    );
  }

  /// ======================================================
  /// MOBILE CARD
  /// ======================================================

  Widget _mobileCard(
    BuildContext context,
    String classId,
    String className,
  ) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [
        _classHeader(className),

        const SizedBox(height: 18),

        SizedBox(
          width: double.infinity,

          child: ElevatedButton.icon(
            onPressed: () {
              _showPromoteDialog(
                context,
                className,
              );
            },

            icon: const Icon(Icons.upgrade),

            label: const Text(
              "Promote Class",
            ),
          ),
        ),

        const SizedBox(height: 10),

        SizedBox(
          width: double.infinity,

          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),

            onPressed: () {
              _showDeleteDialog(
                classId,
                className,
              );
            },

            icon: const Icon(Icons.delete),

            label: const Text(
              "Delete Class",
            ),
          ),
        ),
      ],
    );
  }

  /// ======================================================
  /// DESKTOP CARD
  /// ======================================================

  Widget _desktopCard(
    BuildContext context,
    String classId,
    String className,
  ) {
    return Row(
      children: [
        Expanded(
          child: _classHeader(className),
        ),

        ElevatedButton.icon(
          onPressed: () {
            _showPromoteDialog(
              context,
              className,
            );
          },

          icon: const Icon(Icons.upgrade),

          label: const Text("Promote"),
        ),

        const SizedBox(width: 12),

        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
          ),

          onPressed: () {
            _showDeleteDialog(
              classId,
              className,
            );
          },

          icon: const Icon(Icons.delete),

          label: const Text("Delete"),
        ),
      ],
    );
  }

  /// ======================================================
  /// CLASS HEADER
  /// ======================================================

  Widget _classHeader(String className) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(14),

          decoration: BoxDecoration(
            color: Colors.blue.shade50,

            borderRadius:
                BorderRadius.circular(16),
          ),

          child: Icon(
            Icons.school,
            color: Colors.blue.shade700,
          ),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [
              Text(
                className,

                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 4),

              const Text(
                "Manage class promotion",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// ======================================================
  /// PROMOTE DIALOG
  /// ======================================================

  void _showPromoteDialog(
  BuildContext context,
  String currentClass,
) {
  String? selectedClass;

  Get.dialog(
    AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      title: const Text(
        "Promote Class",
      ),

      content: StreamBuilder<
          QuerySnapshot<Map<String, dynamic>>>(
        stream: controller.getAllClasses(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const SizedBox(
              height: 70,
              child: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          final classes = snapshot.data!.docs;

          return DropdownButtonFormField<String>(
            decoration: InputDecoration(
              labelText: "Select Next Class",

              border: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(12),
              ),
            ),

            items: classes.map((doc) {

              final data = doc.data();

              final className =
                  "${data['name']}-${data['section']}";

              return DropdownMenuItem<String>(
                value: className,
                child: Text(className),
              );
            }).toList(),

            onChanged: (v) {
              selectedClass = v;
            },
          );
        },
      ),

      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text("Cancel"),
        ),

        ElevatedButton(
          onPressed: () async {

            if (selectedClass == null) {
              Get.snackbar(
                "Error",
                "Please select class",
              );
              return;
            }

            Get.back();

            await controller.promoteClass(
              currentClass: currentClass,
              nextClass: selectedClass!,
            );
          },

          child: const Text("Promote"),
        ),
      ],
    ),
  );
}

  /// ======================================================
  /// DELETE DIALOG
  /// ======================================================

  void _showDeleteDialog(
    String classId,
    String className,
  ) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(20),
        ),

        title: const Text(
          "Delete Class",
        ),

        content: Text(
          "Delete $className and all students?",
        ),

        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Cancel"),
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),

            onPressed: () async {
              Get.back();

              await controller.deleteClass(
                classId: classId,
                className: className,
              );
            },

            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }
}