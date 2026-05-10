import 'package:esc/src/features/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardBackWrapper extends StatelessWidget {
  final Widget child;

  const DashboardBackWrapper({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;

        authController.navigateToDashboard();
      },
      child: child,
    );
  }
}