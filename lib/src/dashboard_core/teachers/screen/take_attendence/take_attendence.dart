import 'package:esc/src/dashboard_core/common_widgets/dashboard_back_wrapper.dart';
import 'package:esc/src/dashboard_core/common_widgets/performance_card.dart';
import 'package:esc/src/dashboard_core/teachers/controller/teacher_student_attendence_controller.dart';
import 'package:esc/src/features/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class TeacherAttendanceScreen extends StatelessWidget {
  TeacherAttendanceScreen({super.key});
  final authController = Get.find<AuthController>();


  final c = Get.put(
    TeacherAttendanceController(),
  );

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    final isTablet = size.width > 700;

    return DashboardBackWrapper(
      child: Scaffold(
        backgroundColor: const Color(0xffF5F7FB),
      
        bottomNavigationBar:
            _submitButton(isTablet),
      
        body: SafeArea(
          child: Obx(() {
      
            if (c.isLoading.value) {
      
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
      
            return RefreshIndicator(
              onRefresh: () async {
      
                await c.fetchStudents();
              },
      
              child: SingleChildScrollView(
                physics:
                    const AlwaysScrollableScrollPhysics(),
      
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 24 : 16,
                  vertical: isTablet ? 20 : 12,
                ),
      
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth:
                          isTablet ? 950 : 600,
                    ),
      
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
      
                      children: [
      
                        /// HEADER
                        _header(isTablet),
      
                        const SizedBox(height: 20),
      
                        /// HERO CARD
                       // _teacherHeroCard(
                         // isTablet,
                       // ),
      
                        const SizedBox(height: 22),
      
                        /// CLASS + PERIOD
                        isTablet
                            ? Row(
                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,
      
                                children: [
      
                                  Expanded(
                                    child:
                                        _classSelector(),
                                  ),
      
                                  const SizedBox(
                                      width: 16),
      
                                  Expanded(
                                    child:
                                        _periodSelector(),
                                  ),
                                ],
                              )
                            : Column(
                                children: [
      
                                  _classSelector(),
      
                                  const SizedBox(
                                      height: 16),
      
                                  _periodSelector(),
                                ],
                              ),
      
                        const SizedBox(height: 20),
      
                        /// STATS
                        _statsSection(isTablet),
      
                        const SizedBox(height: 20),
      
                        /// ATTENDANCE LIST
                        _attendanceList(
                          isTablet,
                        ),
      
                        const SizedBox(height: 20),
      
                        /// REPORT
                        PerformanceCard(
                          title:
                              "Monthly Attendance Report",
      
                          subtitle:
                              "Download attendance PDF report",
      
                          onViewPressed: () {},
      
                          onDownloadPressed: () {
      
                            if (!c.isPdfLoading.value) {
      
                              c.generateMonthlyPdf(
                                c.selectedClassId
                                    .value,
                              );
                            }
                          },
                        ),
      
                        const SizedBox(height: 120),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

/// =====================================================
/// HEADER
/// =====================================================

Widget _header(bool isTablet) {

  return Column(
    crossAxisAlignment:
        CrossAxisAlignment.start,

    children: [

      Text(
        "Attendance Dashboard",

        style: TextStyle(
          fontSize: isTablet ? 30 : 24,
          fontWeight: FontWeight.bold,
          color: const Color(0xff1E293B),
        ),
      ),

      const SizedBox(height: 6),

      Text(
        DateFormat(
          'EEEE, dd MMMM yyyy',
        ).format(DateTime.now()),

        style: TextStyle(
          fontSize: 14,
          color: Colors.grey.shade600,
        ),
      ),
    ],
  );
}

/// =====================================================
/// HERO CARD
/// =====================================================

/*Widget _teacherHeroCard(bool isTablet) {

  final c =
      Get.find<TeacherAttendanceController>();

  return Obx(() {

    return Container(
      width: double.infinity,

      padding: EdgeInsets.all(
        isTablet ? 28 : 22,
      ),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,

          colors: [
            Color(0xff3B82F6),
            Color(0xff2563EB),
          ],
        ),

        borderRadius:
            BorderRadius.circular(28),
      ),

      child: Row(
        children: [

          Container(
            height: isTablet ? 75 : 65,
            width: isTablet ? 75 : 65,

            decoration: BoxDecoration(
              color:
                  Colors.white.withOpacity(0.18),

              shape: BoxShape.circle,
            ),

            child: Icon(
              Icons.person_rounded,
              color: Colors.white,
              size: isTablet ? 40 : 34,
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  "Welcome Back 👋",

                  style: TextStyle(
                    color:
                        Colors.white.withOpacity(
                      0.85,
                    ),

                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  c.teacherName.value,

                  style: TextStyle(
                    color: Colors.white,

                    fontSize:
                        isTablet ? 24 : 20,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "Take period-wise attendance professionally and manage student records easily.",

                  style: TextStyle(
                    color:
                        Colors.white.withOpacity(
                      0.85,
                    ),

                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  });
}*/

/// =====================================================
/// CLASS SELECTOR
/// =====================================================

Widget _classSelector() {

  final c =
      Get.find<TeacherAttendanceController>();

  return Obx(() {

    return _sectionCard(
      title: "Select Class",

      icon: Icons.school_rounded,

      child: Wrap(
        spacing: 10,
        runSpacing: 10,

        children: c.classes.map((cls) {

          final selected =
              cls['id'] ==
                  c.selectedClassId.value;

          return InkWell(
            borderRadius:
                BorderRadius.circular(14),

            onTap: () async {

  c.selectedClassId.value =
      cls['id'];

  c.selectedClassName.value =
      cls['name'];

  await c.fetchStudents();
},

            child: AnimatedContainer(
              duration:
                  const Duration(
                milliseconds: 250,
              ),

              padding:
                  const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 12,
              ),

              decoration: BoxDecoration(
                color: selected
                    ? const Color(
                        0xff2563EB)
                    : Colors.grey.shade100,

                borderRadius:
                    BorderRadius.circular(
                        14),

                border: Border.all(
                  color: selected
                      ? Colors.transparent
                      : Colors.grey.shade300,
                ),
              ),

              child: Text(
                cls['name'],

                style: TextStyle(
                  color: selected
                      ? Colors.white
                      : Colors.black87,

                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  });
}

/// =====================================================
/// PERIOD SELECTOR
/// =====================================================

Widget _periodSelector() {

  final c =
      Get.find<TeacherAttendanceController>();

  return Obx(() {

    return _sectionCard(
      title: "Select Period",

      icon: Icons.schedule_rounded,

      child: Wrap(
        spacing: 10,
        runSpacing: 10,

        children:
            c.periods.map((period) {

          final selected =
              c.selectedPeriod.value ==
                  period;

          return InkWell(
            borderRadius:
                BorderRadius.circular(14),

            onTap: () {

              c.selectedPeriod.value =
                  period;
            },

            child: AnimatedContainer(
              duration:
                  const Duration(
                milliseconds: 250,
              ),

              padding:
                  const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 12,
              ),

              decoration: BoxDecoration(
                color: selected
                    ? Colors.green
                    : Colors.grey.shade100,

                borderRadius:
                    BorderRadius.circular(
                        14),

                border: Border.all(
                  color: selected
                      ? Colors.transparent
                      : Colors.grey.shade300,
                ),
              ),

              child: Text(
                period,

                style: TextStyle(
                  color: selected
                      ? Colors.white
                      : Colors.black87,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  });
}

/// =====================================================
/// STATS
/// =====================================================

Widget _statsSection(bool isTablet) {

  final c =
      Get.find<TeacherAttendanceController>();

  return Obx(() {

    return Row(
      children: [

        Expanded(
          child: _statCard(
            "Students",
            c.total.toString(),
            Icons.people_alt_rounded,
            const Color(0xff2563EB),
          ),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: _statCard(
            "Present",
            c.present.toString(),
            Icons.check_circle_rounded,
            Colors.green,
          ),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: _statCard(
            "Absent",
            c.absent.toString(),
            Icons.cancel_rounded,
            Colors.red,
          ),
        ),
      ],
    );
  });
}

Widget _statCard(
  String title,
  String value,
  IconData icon,
  Color color,
) {

  return Container(
    height: 130,

    padding: const EdgeInsets.all(18),

    decoration: BoxDecoration(
      color: color,

      borderRadius:
          BorderRadius.circular(24),
    ),

    child: Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        Icon(
          icon,
          color: Colors.white,
          size: 30,
        ),

        const Spacer(),

        Text(
          value,

          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          title,

          style: const TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}

/// =====================================================
/// ATTENDANCE LIST
/// =====================================================

Widget _attendanceList(bool isTablet) {

  final c =
      Get.find<TeacherAttendanceController>();

  return _sectionCard(
    title: "Students Attendance",

    icon: Icons.groups_rounded,

    child: Column(
      children: [

        /// SEARCH

        TextField(
          onChanged: c.search,

          decoration: InputDecoration(
            hintText:
                "Search student by name or roll no",

            prefixIcon:
                const Icon(Icons.search),

            filled: true,

            fillColor:
                Colors.grey.shade100,

            contentPadding:
                const EdgeInsets.symmetric(
              vertical: 0,
            ),

            border: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(
                16,
              ),

              borderSide: BorderSide.none,
            ),
          ),
        ),

        const SizedBox(height: 20),

        /// LIST

        Obx(() {

          if (c.filteredStudents.isEmpty) {

            return Padding(
              padding:
                  const EdgeInsets.all(30),

              child: Column(
                children: [

                  Icon(
                    Icons.people_outline,
                    size: 60,
                    color: Colors.grey.shade400,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "No students found",

                    style: TextStyle(
                      color:
                          Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            shrinkWrap: true,

            physics:
                const NeverScrollableScrollPhysics(),

            itemCount:
                c.filteredStudents.length,

            separatorBuilder:
                (_, __) =>
                    const SizedBox(height: 12),

            itemBuilder: (_, i) {

              final s =
                  c.filteredStudents[i];

              return Container(
                padding:
                    const EdgeInsets.all(14),

                decoration: BoxDecoration(
                  color:
                      Colors.grey.shade50,

                  borderRadius:
                      BorderRadius.circular(
                          18),

                  border: Border.all(
                    color:
                        Colors.grey.shade200,
                  ),
                ),

                child: Row(
                  children: [

                    CircleAvatar(
                      radius: 26,

                      backgroundColor:
                          Colors.blue.shade100,

                      backgroundImage:
                          s['image'] != null &&
                                  s['image'] !=
                                      ""
                              ? NetworkImage(
                                  s['image'],
                                )
                              : null,

                      child: s['image'] ==
                                  null ||
                              s['image'] == ""
                          ? const Icon(
                              Icons.person,
                            )
                          : null,
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          Text(
                            s['name'],

                            style:
                                const TextStyle(
                              fontWeight:
                                  FontWeight
                                      .bold,

                              fontSize: 15,
                            ),
                          ),

                          const SizedBox(
                              height: 4),

                          Text(
                            "Roll No : ${s['rollNo']}",

                            style: TextStyle(
                              color: Colors
                                  .grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    _attendanceSwitch(
                      s['id'],
                    ),
                  ],
                ),
              );
            },
          );
        }),
      ],
    ),
  );
}

/// =====================================================
/// SWITCH
/// =====================================================

Widget _attendanceSwitch(String id) {

  final c =
      Get.find<TeacherAttendanceController>();

  return Obx(() {

    final isPresent =
        c.attendanceStatus[id] ==
            "present";

    return InkWell(
      borderRadius:
          BorderRadius.circular(30),

      onTap: () {

        if (isPresent) {

          c.markAbsent(id);

        } else {

          c.markPresent(id);
        }
      },

      child: AnimatedContainer(
        duration:
            const Duration(milliseconds: 250),

        width: 110,
        height: 44,

        decoration: BoxDecoration(
          color: isPresent
              ? Colors.green
              : Colors.red,

          borderRadius:
              BorderRadius.circular(30),
        ),

        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            Icon(
              isPresent
                  ? Icons.check
                  : Icons.close,

              color: Colors.white,
              size: 18,
            ),

            const SizedBox(width: 6),

            Text(
              isPresent
                  ? "Present"
                  : "Absent",

              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  });
}

/// =====================================================
/// COMMON SECTION CARD
/// =====================================================

Widget _sectionCard({
  required String title,
  required IconData icon,
  required Widget child,
}) {

  return Container(
    width: double.infinity,

    padding: const EdgeInsets.all(18),

    decoration: BoxDecoration(
      color: Colors.white,

      borderRadius:
          BorderRadius.circular(24),

      boxShadow: [
        BoxShadow(
          color:
              Colors.black.withOpacity(0.04),

          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    ),

    child: Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        Row(
          children: [

            Icon(
              icon,
              color: const Color(0xff2563EB),
            ),

            const SizedBox(width: 10),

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

/// =====================================================
/// SUBMIT BUTTON
/// =====================================================

Widget _submitButton(bool isTablet) {

  final c =
      Get.find<TeacherAttendanceController>();

  return Container(
    padding: EdgeInsets.fromLTRB(
      16,
      12,
      16,
      isTablet ? 20 : 16,
    ),

    decoration: const BoxDecoration(
      color: Colors.white,
    ),

    child: SafeArea(
      top: false,

      child: SizedBox(
        height: 58,

        child: ElevatedButton(
          style:
              ElevatedButton.styleFrom(
            elevation: 0,

            backgroundColor:
                const Color(0xff2563EB),

            shape:
                RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(
                18,
              ),
            ),
          ),

          onPressed: () {

            c.submitAttendance();
          },

          child: Obx(() {

            if (c.isLoading.value) {

              return const SizedBox(
                height: 22,
                width: 22,

                child:
                    CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.5,
                ),
              );
            }

            return Text(
              "Submit ${c.selectedPeriod.value} Attendance",

              style: TextStyle(
                fontSize:
                    isTablet ? 17 : 15,

                fontWeight:
                    FontWeight.bold,
              ),
            );
          }),
        ),
      ),
    ),
  );
}