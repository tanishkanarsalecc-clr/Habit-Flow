import '../models/habit_model.dart';

class HabitProvider {
  static List<Habit> habits = [];

  static void addHabit(String name) {
    habits.add(
      Habit(
        name: name,
      ),
    );
  }

  static void deleteHabit(int index) {
    habits.removeAt(index);
  }

  static int completedHabits() {
    return habits
        .where((habit) => habit.isCompleted)
        .length;
  }

  static void resetHabits() {
    for (var habit in habits) {
      habit.isCompleted = false;
    }
  }
}