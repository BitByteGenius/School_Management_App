import 'package:esc/src/dashboard_core/common_widgets/dashboard_back_wrapper.dart';
import 'package:esc/src/features/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TravelScreen extends StatelessWidget {
   TravelScreen({super.key});

final authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return DashboardBackWrapper(
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FB),
      
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
      
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
      
              children: [
      
                /// ================= BUS ICON =================
                Container(
                  padding: const EdgeInsets.all(30),
      
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        spreadRadius: 5,
                      )
                    ],
                  ),
      
                  child: Icon(
                    Icons.directions_bus_filled,
                    size: size.width * 0.25,
                    color: Colors.blue,
                  ),
                ),
      
                const SizedBox(height: 30),
      
                /// ================= TITLE =================
                const Text(
                  "Bus is on the way",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
      
                const SizedBox(height: 10),
      
                /// ================= SUBTITLE =================
                const Text(
                  "Kindly keep patience",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                  ),
                ),
      
                const SizedBox(height: 30),
      
                /// ================= LOADING INDICATOR =================
                const CircularProgressIndicator(
                  color: Colors.blue,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}