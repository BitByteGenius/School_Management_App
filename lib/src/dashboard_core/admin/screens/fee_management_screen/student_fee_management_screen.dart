import 'package:esc/src/dashboard_core/admin/controller/Fees_controller/admin_fee_controller.dart';
import 'package:esc/src/dashboard_core/admin/screens/fee_management_screen/fee_collection_screen.dart';
import 'package:esc/src/dashboard_core/admin/screens/fee_management_screen/fee_structure_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminFeeDashboard extends StatelessWidget {
  final c = Get.put(AdminFeeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Fee Dashboard")),
      body: Column(
        children: [
          // Top Cards
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _card("Total", "₹0"),
              _card("Pending", "₹0"),
              _card("Today", "₹0"),
              _card("Monthly", "₹0"),
            ],
          ),

          Expanded(
            child: ListView(
              children: [
                ListTile(
                    title: Text("Fee Structure"),
                    trailing: Icon(Icons.arrow_forward),
                    onTap: () {
                      Get.to(() => FeeStructureScreen());
                    }),
                ListTile(
                  title: Text("Collect Fees"),
                  trailing: Icon(Icons.arrow_forward),
                  onTap: () {
                    Get.to(() => FeeCollectionScreen());
                  },
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _card(String title, String value) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Text(title),
            SizedBox(height: 5),
            Text(value),
          ],
        ),
      ),
    );
  }
}
