import 'package:flutter/material.dart';
import '../models/habit_model.dart';

class HabitTile extends StatelessWidget {
  final Habit habit;
  final Function(bool?) onChanged;
  final VoidCallback onDelete;

  const HabitTile({
    super.key,
    required this.habit,
    required this.onChanged,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: habit.isCompleted
              ? Colors.green
              : Colors.transparent,
        ),
      ),
      child: ListTile(
        leading: Checkbox(
          value: habit.isCompleted,
          activeColor: Colors.green,
          onChanged: onChanged,
        ),
        title: Text(
          habit.name,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            decoration: habit.isCompleted
                ? TextDecoration.lineThrough
                : null,
          ),
        ),
        subtitle: Text(
          habit.isCompleted
              ? "Completed ✅"
              : "Pending ⏳",
          style: TextStyle(
            color: habit.isCompleted
                ? Colors.green
                : Colors.orange,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(
            Icons.delete_outline,
            color: Colors.redAccent,
          ),
          onPressed: onDelete,
        ),
      ),
    );
  }
}