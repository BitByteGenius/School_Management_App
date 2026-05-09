import 'package:esc/src/dashboard_core/student/screens/drawer/update_profile/update_profile.dart';
import 'package:esc/src/features/authentication/screens/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentDrawer extends StatelessWidget {
  final String studentName;
  final String studentClass;
  final String? imageUrl;

  const StudentDrawer({
    super.key,
    required this.studentName,
    required this.studentClass,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {

    return Drawer(

      backgroundColor: const Color(0xffF4F7FC),

      child: Column(
        children: [

          /// ================= HEADER =================

          Container(
            width: double.infinity,

            padding: const EdgeInsets.only(
              top: 60,
              left: 20,
              right: 20,
              bottom: 25,
            ),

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
              children: [

                CircleAvatar(
                  radius: 42,

                  backgroundColor: Colors.white,

                  backgroundImage:
                      imageUrl != null &&
                              imageUrl!.isNotEmpty
                          ? NetworkImage(imageUrl!)
                          : null,

                  child:
                      imageUrl == null ||
                              imageUrl!.isEmpty
                          ? const Icon(
                              Icons.person,
                              size: 42,
                              color: Colors.indigo,
                            )
                          : null,
                ),

                const SizedBox(height: 14),

                Text(
                  studentName,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  studentClass,

                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// ================= MENU ITEMS =================

          _drawerTile(
            icon: Icons.person_outline,
            title: "Update Profile",

            onTap: () {

              /// NAVIGATION
               Get.to(() => StudentProfileEditScreen());

            },
          ),

          _drawerTile(
            icon: Icons.report_problem_outlined,
            title: "Send Complaint",

            onTap: () {

              /// NAVIGATION
              /// Get.to(() => ComplaintScreen());

            },
          ),

          _drawerTile(
            icon: Icons.support_agent,
            title: "Contact Developer",

            onTap: () {

              Get.dialog(

                AlertDialog(

                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(20),
                  ),

                  title: const Text(
                    "Developer Contact",
                  ),

                  content: const Column(
                    mainAxisSize: MainAxisSize.min,

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Row(
                        children: [

                          Icon(Icons.email),

                          SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              "rahulsingh.resume02@gmail.com",
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 15),

                      Row(
                        children: [

                          Icon(Icons.phone),

                          SizedBox(width: 10),

                          Text("+91 6002515672"),
                        ],
                      ),
                    ],
                  ),

                  actions: [

                    TextButton(
                      onPressed: () {
                        Get.back();
                      },

                      child: const Text(
                        "Close",
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          _drawerTile(
            icon: Icons.lock_outline,
            title: "Privacy Policy",

            onTap: () {},
          ),

          _drawerTile(
            icon: Icons.info_outline,
            title: "About App",

            onTap: () {

              Get.dialog(

                AlertDialog(

                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(20),
                  ),

                  title: const Text(
                    "About App",
                  ),

                  content: const Text(
                    "Smart School Management App\nVersion 1.0.0",
                  ),

                  actions: [

                    TextButton(
                      onPressed: () {
                        Get.back();
                      },

                      child: const Text(
                        "OK",
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          const Spacer(),

          /// ================= LOGOUT =================

          Padding(
            padding: const EdgeInsets.all(18),

            child: SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton.icon(

                style:
                    ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,

                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(18),
                  ),
                ),

                onPressed: () {

                  Get.dialog(

                    AlertDialog(

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                                20),
                      ),

                      title: const Text(
                        "Logout",
                      ),

                      content: const Text(
                        "Are you sure you want to logout?",
                      ),

                      actions: [

                        TextButton(
                          onPressed: () {
                            Get.back();
                          },

                          child: const Text(
                            "Cancel",
                          ),
                        ),

                        ElevatedButton(
                          onPressed: () {

                            /// LOGOUT LOGIC

                            Get.to(()=>LoginScreen());

                          },

                          child: const Text(
                            "Logout",
                          ),
                        ),
                      ],
                    ),
                  );
                },

                icon: const Icon(
                  Icons.logout,
                  color: Colors.white,
                ),

                label: const Text(
                  "Logout",

                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// =======================================================
/// DRAWER TILE
/// =======================================================

Widget _drawerTile({
  required IconData icon,
  required String title,
  required VoidCallback onTap,
}) {

  return Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: 14,
      vertical: 4,
    ),

    child: Material(

      color: Colors.white,

      borderRadius:
          BorderRadius.circular(18),

      child: ListTile(

        onTap: onTap,

        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(18),
        ),

        leading: Container(
          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            color:
                Colors.indigo.withOpacity(0.1),

            borderRadius:
                BorderRadius.circular(12),
          ),

          child: Icon(
            icon,
            color: Colors.indigo,
          ),
        ),

        title: Text(
          title,

          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
        ),
      ),
    ),
  );
}