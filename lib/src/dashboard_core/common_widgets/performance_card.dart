import 'package:flutter/material.dart';

class PerformanceCard extends StatelessWidget {
  final String title;
  final String subtitle;

  final VoidCallback onViewPressed;
  final VoidCallback onDownloadPressed;

  final String viewText;
  final String downloadText;

  const PerformanceCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onViewPressed,
    required this.onDownloadPressed,
    this.viewText = "View Reports",
    this.downloadText = "Download PDF",
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xff1e2a78), Color(0xff2d3ea8)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TITLE
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          /// SUBTITLE
          Text(
            subtitle,
            style: const TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 15),

          /// BUTTONS
          Row(
            children: [
              ElevatedButton(
                onPressed: onViewPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xff1e2a78),
                ),
                child: Text(viewText),
              ),

              const SizedBox(width: 10),

              OutlinedButton(
                onPressed: onDownloadPressed,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white),
                ),
                child: Text(downloadText),
              ),
            ],
          ),
        ],
      ),
    );
  }
}