class Exercise {
  final String id;
  String name;
  String? imagePath; // local file path or URL
  bool isCompleted;
  String sets;
  String reps;

  Exercise({
    required this.id,
    required this.name,
    this.imagePath,
    this.isCompleted = false,
    this.sets = '3',
    this.reps = '10',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'imagePath': imagePath,
        'isCompleted': isCompleted,
        'sets': sets,
        'reps': reps,
      };

  factory Exercise.fromJson(Map<String, dynamic> json) => Exercise(
        id: json['id'],
        name: json['name'],
        imagePath: json['imagePath'],
        isCompleted: json['isCompleted'] ?? false,
        sets: json['sets'] ?? '3',
        reps: json['reps'] ?? '10',
      );
}
