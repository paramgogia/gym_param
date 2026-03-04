import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/exercise.dart';
import '../providers/workout_provider.dart';

class ExerciseTile extends StatelessWidget {
  final String dayId;
  final Exercise exercise;

  const ExerciseTile({super.key, required this.dayId, required this.exercise});

  bool get _isUrl =>
      exercise.imagePath != null &&
      (exercise.imagePath!.startsWith('http://') ||
          exercise.imagePath!.startsWith('https://'));

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(exercise.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.red.shade900,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) =>
          context.read<WorkoutProvider>().deleteExercise(dayId, exercise.id),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: exercise.isCompleted
              ? const Color(0xFF1A2A1A)
              : const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: exercise.isCompleted
                  ? Colors.greenAccent.withOpacity(0.3)
                  : Colors.white10),
        ),
        child: Row(
          children: [
            // Image
            if (exercise.imagePath != null)
              ClipRRect(
                borderRadius:
                    const BorderRadius.horizontal(left: Radius.circular(14)),
                child: SizedBox(
                  width: 80,
                  height: 80,
                  child: _isUrl
                      ? Image.network(exercise.imagePath!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Icon(
                              Icons.broken_image,
                              color: Colors.white24))
                      : Image.file(File(exercise.imagePath!),
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Icon(
                              Icons.broken_image,
                              color: Colors.white24)),
                ),
              ),
            // Info
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exercise.name,
                      style: TextStyle(
                        color: exercise.isCompleted
                            ? Colors.white38
                            : Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        decoration: exercise.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${exercise.sets} sets × ${exercise.reps} reps',
                      style:
                          const TextStyle(color: Colors.orange, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
            // Checkbox
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: GestureDetector(
                onTap: () => context
                    .read<WorkoutProvider>()
                    .toggleExercise(dayId, exercise.id),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: exercise.isCompleted
                        ? Colors.greenAccent
                        : Colors.transparent,
                    border: Border.all(
                        color: exercise.isCompleted
                            ? Colors.greenAccent
                            : Colors.white38,
                        width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: exercise.isCompleted
                      ? const Icon(Icons.check, color: Colors.black, size: 18)
                      : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
