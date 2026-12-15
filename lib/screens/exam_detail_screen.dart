import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../widgets/info_row.dart';

class ExamDetailScreen extends StatelessWidget {
  const ExamDetailScreen({super.key, required this.exam});

  final Exam exam;

  // Remaining time in the format "X дена, Y часа"
  String remainingTime() {
    final Duration difference = exam.dateTime.difference(DateTime.now());
    if (difference.isNegative) {
      return 'Испитот е поминат';
    }
    final int days = difference.inDays;
    final int hours = difference.inHours % 24;
    return '$days дена, $hours часа';
  }

  @override
  Widget build(BuildContext context) {
    final Color iconColor = exam.isPast ? Colors.grey : Colors.blue;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Детали за испит'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Subject name
                Row(
                  children: [
                    Icon(Icons.school, size: 32, color: iconColor),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        exam.subject,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 30),

                // Date and time
                InfoRow(icon: Icons.calendar_today, text: 'Датум: ${exam.formattedDate}', color: iconColor),
                const SizedBox(height: 10),
                InfoRow(icon: Icons.access_time, text: 'Време: ${exam.formattedTime}', color: iconColor),
                const Divider(height: 30),

                // Rooms as chips
                const Text(
                  'Простории',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final room in exam.rooms)
                      Chip(
                        avatar: const Icon(Icons.meeting_room),
                        label: Text(room),
                      ),
                  ],
                ),
                const Divider(height: 30),

                // Remaining time until the exam
                const Text(
                  'Преостанато време до испитот',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: exam.isPast ? Colors.grey.shade300 : Colors.green.shade50,
                    border: Border.all(color: exam.isPast ? Colors.grey : Colors.green),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    remainingTime(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: exam.isPast ? Colors.grey.shade800 : Colors.green.shade800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
