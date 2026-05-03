import 'package:esc/src/dashboard_core/admin/controller/student_controller/add_student_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/class_controller.dart';
import 'package:esc/src/dashboard_core/admin/models/admin_student.model.dart';
import 'package:esc/src/dashboard_core/admin/screens/student_management/add_student.dart';
import 'package:esc/src/dashboard_core/admin/screens/student_management/widget/student_profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentManagementScreen extends StatefulWidget {
  const StudentManagementScreen({super.key});

  @override
  State<StudentManagementScreen> createState() => _StudentManagementScreenState();
}

class _StudentManagementScreenState extends State<StudentManagementScreen> {
  late final StudentController controller;

  @override
  void initState() {
    super.initState();

    // Initialize controller
    controller = Get.put(StudentController());
      Get.put(ClassController());

    
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Students"),
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 10),
          Icon(Icons.filter_list),
          SizedBox(width: 10),
        ],
      ),

        floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
         Get.to(() => AddEditStudentScreen(
          student: null,
          classes: controller.classes,
         ));
         },
         icon: const Icon(Icons.add),
         label: const Text("Add Student"),
         ),

      body: Column(
        children: [
          _searchBar(),
          _classFilter(),

          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.filteredStudents.isEmpty) {
                return const Center(child: Text("No students found"));
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.filteredStudents.length,
                itemBuilder: (_, index) {
                  final student = controller.filteredStudents[index];
                  return _studentCard(student);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  // 🔍 Search Bar
  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        onChanged: (val) => controller.searchQuery.value = val,
        decoration: InputDecoration(
          hintText: "Search by name or roll number...",
          prefixIcon: const Icon(Icons.search),
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }

  // 🎯 Filter Chips
  Widget _classFilter() {
    return SizedBox(
      height: 50,
      child: Obx(() => ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.classes.length,
            itemBuilder: (_, index) {
              final cls = controller.classes[index];
              final isSelected = controller.selectedClass.value == cls;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: ChoiceChip(
                  label: Text(cls),
                  selected: isSelected,
                  onSelected: (_) => controller.selectedClass.value = cls,
                ),
              );
            },
          )),
    );
  }

  // 👤 Student Card (UI like your image)
  Widget _studentCard(StudentModel student) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),

        leading: CircleAvatar(
          radius: 28,
          child: Text(student.fullName[0]),
        ),
          
        title: Text(
          student.fullName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Text(
          "Class ${student.displayClass} • Roll: ${student.rollNumber}",
        ),

        trailing: PopupMenuButton(
          itemBuilder: (_) => [
            const PopupMenuItem(value: 'view', child: Text("View Profile")),
            const PopupMenuItem(value: 'edit', child: Text("Edit")),
            const PopupMenuItem(value: 'delete', child: Text("Delete")),
          ],
          onSelected: (value) {
          if (value == 'view') {
           Get.to(() => StudentProfileScreen(student: student));
            }

            else if (value == 'edit') {
             Get.to(() => AddEditStudentScreen(
               student: student,
              classes: controller.classes,
             ));
             }
              else if (value == 'delete' && student.id != null) {
                Get.defaultDialog(
                  title: "Delete",
                   middleText: "Are you sure?",
                  textConfirm: "Yes",
                 textCancel: "No",
                onConfirm: () {
               controller.deleteStudent(student.id!);
              Get.back();
            },
           );
          }
         }
        ),
      ),
    );
  }
}