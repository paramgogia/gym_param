import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/workout_day.dart';
import '../models/exercise.dart';

class WorkoutProvider extends ChangeNotifier {
  List<WorkoutDay> _days = [];
  final _uuid = const Uuid();
  static const _storageKey = 'workout_days';
  static const _lastResetKey = 'last_reset_date';

  List<WorkoutDay> get days => _days;

  WorkoutProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null) {
      final List decoded = jsonDecode(raw);
      _days = decoded.map((e) => WorkoutDay.fromJson(e)).toList();
    } else {
      _days = _defaultDays();
    }
    await _checkDailyReset(prefs);
    notifyListeners();
  }

  List<WorkoutDay> _defaultDays() => [
        WorkoutDay(id: _uuid.v4(), name: 'Chest Day', emoji: '🏋️'),
        WorkoutDay(id: _uuid.v4(), name: 'Back Day', emoji: '🔙'),
        WorkoutDay(id: _uuid.v4(), name: 'Leg Day', emoji: '🦵'),
        WorkoutDay(id: _uuid.v4(), name: 'Shoulder Day', emoji: '💪'),
        WorkoutDay(id: _uuid.v4(), name: 'Arm Day', emoji: '💪'),
      ];

  Future<void> _checkDailyReset(SharedPreferences prefs) async {
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final lastReset = prefs.getString(_lastResetKey);
    if (lastReset != today) {
      for (var day in _days) {
        for (var ex in day.exercises) {
          ex.isCompleted = false;
        }
      }
      await prefs.setString(_lastResetKey, today);
      await _save();
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(_days.map((d) => d.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }

  void addDay(String name, String emoji) {
    _days.add(WorkoutDay(id: _uuid.v4(), name: name, emoji: emoji));
    _save();
    notifyListeners();
  }

  void deleteDay(String dayId) {
    _days.removeWhere((d) => d.id == dayId);
    _save();
    notifyListeners();
  }

  void addExercise(
      String dayId, String name, String sets, String reps, String? imagePath) {
    final day = _days.firstWhere((d) => d.id == dayId);
    day.exercises.add(Exercise(
      id: _uuid.v4(),
      name: name,
      sets: sets,
      reps: reps,
      imagePath: imagePath,
    ));
    _save();
    notifyListeners();
  }

  void deleteExercise(String dayId, String exerciseId) {
    final day = _days.firstWhere((d) => d.id == dayId);
    day.exercises.removeWhere((e) => e.id == exerciseId);
    _save();
    notifyListeners();
  }

  void toggleExercise(String dayId, String exerciseId) {
    final day = _days.firstWhere((d) => d.id == dayId);
    final ex = day.exercises.firstWhere((e) => e.id == exerciseId);
    ex.isCompleted = !ex.isCompleted;
    _save();
    notifyListeners();
  }

  void resetDay(String dayId) {
    final day = _days.firstWhere((d) => d.id == dayId);
    for (var ex in day.exercises) {
      ex.isCompleted = false;
    }
    _save();
    notifyListeners();
  }
}
