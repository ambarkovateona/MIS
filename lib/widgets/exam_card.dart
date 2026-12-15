import 'package:flutter/material.dart';

import '../models/exam.dart';
import 'info_row.dart';

class ExamCard extends StatelessWidget {
  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  final Exam exam;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Different colors for past and upcoming exams
    final Color cardColor = exam.isPast ? Colors.grey.shade300 : Colors.blue.shade50;
    final Color iconColor = exam.isPast ? Colors.grey : Colors.blue;

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: exam.isPast ? 0 : 3,
        color: cardColor,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.menu_book, color: iconColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.subject,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              InfoRow(icon: Icons.calendar_today, text: exam.formattedDate, color: iconColor),
              const SizedBox(height: 6),
              InfoRow(icon: Icons.access_time, text: exam.formattedTime, color: iconColor),
              const SizedBox(height: 6),
              InfoRow(icon: Icons.meeting_room, text: exam.rooms.join(', '), color: iconColor),
            ],
          ),
        ),
      ),
    );
  }
}
