import 'package:flutter/material.dart';

class TeacherScheduleCard extends StatelessWidget {
  final String className;
  final String subjectName;
  final String period;
  final String day;

  const TeacherScheduleCard({
    super.key,
    required this.className,
    required this.subjectName,
    required this.period,
    required this.day,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(18),

        border: Border.all(
          color: Colors.blue.shade100,
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          /// CLASS + PERIOD
          Row(
            children: [

              Expanded(
                child: Row(
                  children: [

                    Icon(
                      Icons.class_,
                      size: 18,
                      color: Colors.blue.shade700,
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: Text(
                        className,

                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  period,

                  style: TextStyle(
                    color: Colors.blue.shade900,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// SUBJECT
          Row(
            children: [

              Icon(
                Icons.menu_book,
                size: 18,
                color: Colors.orange.shade700,
              ),

              const SizedBox(width: 8),

              Expanded(
                child: Text(
                  subjectName,

                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// DAY
          Row(
            children: [

              Icon(
                Icons.calendar_today,
                size: 18,
                color: Colors.green.shade700,
              ),

              const SizedBox(width: 8),

              Text(
                day,

                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}