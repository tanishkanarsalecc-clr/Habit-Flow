import 'package:flutter/material.dart';

class ProgressWidget extends StatelessWidget {
  final int completed;
  final int total;

  const ProgressWidget({
    super.key,
    required this.completed,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(15),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          "Progress: $completed / $total Habits Completed",
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}