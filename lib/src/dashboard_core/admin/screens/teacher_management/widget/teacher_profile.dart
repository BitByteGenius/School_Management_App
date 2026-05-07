import 'package:esc/src/dashboard_core/admin/controller/subjects_controller.dart';
import 'package:esc/src/dashboard_core/admin/models/subject_modals.dart';
import 'package:esc/src/dashboard_core/common_widgets/assigned_class_chip.dart';
import 'package:esc/src/dashboard_core/common_widgets/teacher_schedule_card.dart';
import 'package:flutter/material.dart';
import 'package:esc/src/dashboard_core/admin/models/teacher_model.dart';
import 'package:get/get.dart';

class TeacherProfileScreen extends StatelessWidget {
  final TeacherModel teacher;

  const TeacherProfileScreen({
    super.key,
    required this.teacher,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final subjectController = Get.find<SubjectController>();

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FC),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,

        title: const Text(
          "Teacher Profile",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 850,
            ),

            child: Column(
              children: [

                /// ================= HEADER =================
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xff1E3C72),
                        Color(0xff2A5298),
                      ],
                    ),

                    borderRadius: BorderRadius.circular(28),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),

                  child: Column(
                    children: [

                      /// PROFILE IMAGE
                      CircleAvatar(
                        radius: size.width < 500 ? 45 : 58,
                        backgroundColor: Colors.white,

                        backgroundImage:
                            teacher.profileImage != null &&
                                    teacher.profileImage!.isNotEmpty
                                ? NetworkImage(
                                    teacher.profileImage!,
                                  )
                                : null,

                        child:
                            teacher.profileImage == null ||
                                    teacher.profileImage!.isEmpty
                                ? Text(
                                    teacher.fullName.isNotEmpty
                                        ? teacher.fullName[0].toUpperCase()
                                        : "?",

                                    style: const TextStyle(
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                : null,
                      ),

                      const SizedBox(height: 18),

                      /// NAME
                      Text(
                        teacher.fullName,
                        textAlign: TextAlign.center,

                        style: TextStyle(
                          fontSize:
                              size.width < 500 ? 22 : 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 8),

                      /// SUBJECT
                      Obx(() {
                        final subjectName = subjectController.subjects
                            .firstWhere(
                              (s) =>
                                  s.id ==
                                  teacher.subjectId,

                              orElse: () =>
                                  SubjectModel(
                                id: '',
                                name: 'No Subject',
                              ),
                            )
                            .name;

                        return Container(
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),

                          decoration: BoxDecoration(
                            color:
                                Colors.white.withOpacity(
                              0.15,
                            ),

                            borderRadius:
                                BorderRadius.circular(
                              30,
                            ),
                          ),

                          child: Text(
                            subjectName,

                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),
                        );
                      }),

                      const SizedBox(height: 18),

                      /// STATUS
                      Container(
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),

                        decoration: BoxDecoration(
                          color: teacher.isActive
                              ? Colors.green
                                  .withOpacity(0.2)
                              : Colors.red
                                  .withOpacity(0.2),

                          borderRadius:
                              BorderRadius.circular(
                            20,
                          ),
                        ),

                        child: Row(
                          mainAxisSize:
                              MainAxisSize.min,

                          children: [
                            Icon(
                              Icons.circle,
                              size: 10,

                              color: teacher.isActive
                                  ? Colors.greenAccent
                                  : Colors.redAccent,
                            ),

                            const SizedBox(width: 8),

                            Text(
                              teacher.isActive
                                  ? "Active Teacher"
                                  : "Inactive Teacher",

                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                /// ================= PERSONAL INFO =================
                _sectionCard(
                  title: "Personal Information",
                  icon: Icons.person,

                  child: Column(
                    children: [

                      _infoTile(
                        Icons.phone,
                        "Phone",
                        teacher.phone,
                      ),

                      const Divider(),

                      _infoTile(
                        Icons.email,
                        "Email",
                        teacher.email,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// ================= ASSIGNED CLASSES =================
                _sectionCard(
  title: "Assigned Classes",
  icon: Icons.class_,

  child: teacher.assignedClasses.isEmpty

      ? const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),

          child: Text(
            "No assigned classes",

            style: TextStyle(
              color: Colors.grey,
            ),
          ),
        )

      : Wrap(
          spacing: 10,
          runSpacing: 10,

          children: teacher.assignedClasses.map((c) {

            return AssignedClassChip(
              className: c,
            );

          }).toList(),
        ),
),

                const SizedBox(height: 20),

                /// ================= SCHEDULES =================
_sectionCard(
  title: "Class Schedule",
  icon: Icons.calendar_month,

  child: teacher.schedules.isEmpty
      ? const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Text(
            "No schedule assigned",
            style: TextStyle(color: Colors.grey),
          ),
        )

      : Column(
          children: teacher.schedules.map((schedule) {

            final subjectName = subjectController.subjects
                .firstWhere(
                  (s) => s.id == schedule.subjectId,
                  orElse: () => SubjectModel(
                    id: '',
                    name: 'Unknown Subject',
                  ),
                )
                .name;

            return TeacherScheduleCard(
              className: schedule.className,
              subjectName: subjectName,
              period: schedule.period,
              day: schedule.day,
            );

          }).toList(),
        ),
            ),     
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ================= INFO TILE =================
  Widget _infoTile(
    IconData icon,
    String title,
    String? value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 8,
      ),

      child: Row(
        children: [

          Container(
            padding: const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color: Colors.blue.shade50,

              borderRadius:
                  BorderRadius.circular(12),
            ),

            child: Icon(
              icon,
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
                  title,

                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  value ?? "-",

                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ================= SECTION CARD =================
  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(0.04),
            blurRadius: 10,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Row(
            children: [
              Icon(icon, color: Colors.blue),

              const SizedBox(width: 8),

              Text(
                title,

                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          child,
        ],
      ),
    );
  }
}