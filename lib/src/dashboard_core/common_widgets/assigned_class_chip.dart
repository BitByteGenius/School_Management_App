import 'package:flutter/material.dart';

class AssignedClassChip extends StatelessWidget {
  final String className;

  const AssignedClassChip({
    super.key,
    required this.className,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),

      decoration: BoxDecoration(
        color: Colors.blue.shade50,

        borderRadius: BorderRadius.circular(14),

        border: Border.all(
          color: Colors.blue.shade100,
        ),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [

          Icon(
            Icons.school,
            size: 18,
            color: Colors.blue.shade700,
          ),

          const SizedBox(width: 8),

          Text(
            className,

            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.blue.shade900,
            ),
          ),
        ],
      ),
    );
  }
}