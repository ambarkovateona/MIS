import 'package:flutter/material.dart';

// Badge at the bottom of the screen showing the total number of exams
class ExamCountBadge extends StatelessWidget {
  const ExamCountBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    // SafeArea keeps the badge above the phone's system navigation bar
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.assignment, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                'Вкупно испити: $count',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
