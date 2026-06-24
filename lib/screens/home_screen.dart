import 'package:flutter/material.dart';
import '../providers/habit_provider.dart';
import '../widgets/habit_tile.dart';
import '../widgets/progress_widget.dart';
import '../screens/add_habit_screen.dart';
import '../screens/progress_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final habits = HabitProvider.habits;

    return Scaffold(
      appBar: AppBar(
        title: const Text('HabitFlow'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                HabitProvider.resetHabits();
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProgressScreen(
                    completed: HabitProvider.completedHabits(),
                    total: habits.length,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          ProgressWidget(
            completed: HabitProvider.completedHabits(),
            total: habits.length,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: habits.length,
              itemBuilder: (context, index) {
                return HabitTile(
                  habit: habits[index],
                  onChanged: (value) {
                    setState(() {
                      habits[index].isCompleted = value!;
                    });
                  },
                  onDelete: () {
                    setState(() {
                      HabitProvider.deleteHabit(index);
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddHabitScreen(),
            ),
          );

          if (result != null && result.isNotEmpty) {
            setState(() {
              HabitProvider.addHabit(result);
            });
          }
        },
      ),
    );
  }
}