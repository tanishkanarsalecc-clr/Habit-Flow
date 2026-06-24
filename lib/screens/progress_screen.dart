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
    final progress =
    total == 0 ? 0.0 : completed / total;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Progress Report",
        ),
      ),
      body: Center(
        child: Container(
          margin:
          const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius:
            BorderRadius.circular(25),
          ),
          child: Column(
            mainAxisSize:
            MainAxisSize.min,
            children: [
              SizedBox(
                width: 140,
                height: 140,
                child:
                CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 12,
                ),
              ),

              const SizedBox(height: 25),

              Text(
                "$completed / $total",
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Habits Completed",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 25),

              Container(
                padding:
                const EdgeInsets.all(
                    15),
                decoration:
                BoxDecoration(
                  color: Colors.green
                      .withOpacity(0.15),
                  borderRadius:
                  BorderRadius
                      .circular(15),
                ),
                child: Text(
                  progress >= 0.8
                      ? "🔥 Amazing Work!"
                      : progress >= 0.5
                      ? "💪 Keep Going!"
                      : "🚀 Start Completing Habits!",
                  style:
                  const TextStyle(
                    fontSize: 18,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}