import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  final int completed;
  final int total;

  const ProgressScreen({
    super.key,
    required this.completed,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Progress"),
      ),
      body: Center(
        child: Text(
          "$completed out of $total habits completed",
          style: const TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}