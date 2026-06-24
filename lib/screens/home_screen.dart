import 'package:flutter/material.dart';
import '../providers/habit_provider.dart';
import '../widgets/habit_tile.dart';
import '../widgets/progress_widget.dart';
import '../screens/add_habit_screen.dart';
import '../screens/progress_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final habits = HabitProvider.habits;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0F172A),
              Color(0xFF111827),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding:
                const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                      children: const [
                        Text(
                          "👋 Welcome Back",
                          style: TextStyle(
                            color:
                            Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "HabitFlow",
                          style: TextStyle(
                            color:
                            Colors.white,
                            fontSize: 30,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      color: Colors.white,
                      icon: const Icon(
                        Icons.bar_chart,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProgressScreen(
                                  completed:
                                  HabitProvider
                                      .completedHabits(),
                                  total: habits
                                      .length,
                                ),
                          ),
                        );
                      },
                    )
                  ],
                ),
              ),

              const Padding(
                padding:
                EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                child: Align(
                  alignment:
                  Alignment.centerLeft,
                  child: Text(
                    "🔥 Small habits create big results",
                    style: TextStyle(
                      color:
                      Colors.white70,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              ProgressWidget(
                completed: HabitProvider
                    .completedHabits(),
                total: habits.length,
              ),

              Expanded(
                child: habits.isEmpty
                    ? const Center(
                  child: Text(
                    "No Habits Yet 🚀",
                    style: TextStyle(
                      color:
                      Colors.white54,
                      fontSize: 18,
                    ),
                  ),
                )
                    : ListView.builder(
                  itemCount:
                  habits.length,
                  itemBuilder:
                      (context,
                      index) {
                    return HabitTile(
                      habit:
                      habits[index],
                      onChanged:
                          (value) {
                        setState(() {
                          habits[index]
                              .isCompleted =
                          value!;
                        });
                      },
                      onDelete: () {
                        setState(() {
                          HabitProvider
                              .deleteHabit(
                              index);
                        });
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor:
        const Color(0xFF8B5CF6),
        icon: const Icon(Icons.add),
        label: const Text(
          "New Habit",
        ),
        onPressed: () async {
          final result =
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
              const AddHabitScreen(),
            ),
          );

          if (result != null &&
              result.isNotEmpty) {
            setState(() {
              HabitProvider.addHabit(
                  result);
            });
          }
        },
      ),
    );
  }
}