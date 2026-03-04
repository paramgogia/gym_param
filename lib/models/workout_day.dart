import 'exercise.dart';

class WorkoutDay {
  final String id;
  String name;
  String emoji;
  List<Exercise> exercises;

  WorkoutDay({
    required this.id,
    required this.name,
    this.emoji = '💪',
    List<Exercise>? exercises,
  }) : exercises = exercises ?? [];

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'emoji': emoji,
        'exercises': exercises.map((e) => e.toJson()).toList(),
      };

  factory WorkoutDay.fromJson(Map<String, dynamic> json) => WorkoutDay(
        id: json['id'],
        name: json['name'],
        emoji: json['emoji'] ?? '💪',
        exercises: (json['exercises'] as List<dynamic>? ?? [])
            .map((e) => Exercise.fromJson(e))
            .toList(),
      );

  int get completedCount => exercises.where((e) => e.isCompleted).length;
}
