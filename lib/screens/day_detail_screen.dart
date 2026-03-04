import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/workout_provider.dart';
import 'add_exercise_screen.dart';
import '../widgets/exercise_tile.dart';

class DayDetailScreen extends StatelessWidget {
  final String dayId;
  const DayDetailScreen({super.key, required this.dayId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WorkoutProvider>();
    final day = provider.days.firstWhere((d) => d.id == dayId);

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D0D0D),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          '${day.emoji} ${day.name}',
          style:
              const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.orange),
            tooltip: 'Reset checklist',
            onPressed: () {
              provider.resetDay(dayId);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Checklist reset!'),
                    backgroundColor: Colors.orange),
              );
            },
          ),
        ],
      ),
      body: day.exercises.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.fitness_center,
                      color: Colors.white24, size: 64),
                  const SizedBox(height: 16),
                  const Text('No exercises yet.',
                      style: TextStyle(color: Colors.white38, fontSize: 16)),
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => AddExerciseScreen(dayId: dayId))),
                    icon: const Icon(Icons.add, color: Colors.orange),
                    label: const Text('Add Exercise',
                        style: TextStyle(color: Colors.orange)),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                // Progress bar header
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Today\'s Progress',
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 14)),
                          Text(
                            '${day.completedCount} / ${day.exercises.length}',
                            style: const TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: day.exercises.isEmpty
                              ? 0
                              : day.completedCount / day.exercises.length,
                          minHeight: 8,
                          backgroundColor: Colors.white10,
                          valueColor:
                              const AlwaysStoppedAnimation(Colors.orange),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: day.exercises.length,
                    itemBuilder: (ctx, i) => ExerciseTile(
                      dayId: dayId,
                      exercise: day.exercises[i],
                    ),
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.orange,
        onPressed: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => AddExerciseScreen(dayId: dayId))),
        icon: const Icon(Icons.add, color: Colors.black),
        label: const Text('Add Exercise',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
