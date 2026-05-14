import 'package:esc/src/dashboard_core/admin/screens/fee_management_screen/fee_collection_screen.dart';
import 'package:esc/src/dashboard_core/admin/screens/fee_management_screen/fee_structure_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeeDashboardScreen extends StatelessWidget {
  const FeeDashboardScreen({super.key});

  Widget dashboardCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 30),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white70,
                  ),
                ),
                Flexible(
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget menuTile({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Fee Management"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 1.5,
              children: [
                dashboardCard(
                  title: "Total Collection",
                  value: "₹ 1,25,000",
                  icon: Icons.account_balance_wallet,
                  color: Colors.green,
                ),
                dashboardCard(
                  title: "Pending Dues",
                  value: "₹ 35,000",
                  icon: Icons.warning,
                  color: Colors.red,
                ),
                dashboardCard(
                  title: "Today Collection",
                  value: "₹ 12,000",
                  icon: Icons.today,
                  color: Colors.blue,
                ),
                dashboardCard(
                  title: "Monthly Revenue",
                  value: "₹ 4,80,000",
                  icon: Icons.bar_chart,
                  color: Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 24),
            menuTile(
              title: "Fee Structures",
              icon: Icons.school,
              onTap: () {
                Get.to(() => ManageFeeStructureScreen());
              },
            ),
            menuTile(
              title: "Collect Fees",
              icon: Icons.payments,
              onTap: () {
                Get.to(() => FeeCollectionScreen());
              },
            ),
            menuTile(
              title: "Pending Dues",
              icon: Icons.pending_actions,
              onTap: () {
                Get.toNamed("/pending-dues");
              },
            ),
            menuTile(
              title: "Payment History",
              icon: Icons.history,
              onTap: () {
                Get.toNamed("/payment-history");
              },
            ),
            menuTile(
              title: "Reports",
              icon: Icons.analytics,
              onTap: () {
                Get.toNamed("/fee-reports");
              },
            ),
          ],
        ),
      ),
    );
  }
}
