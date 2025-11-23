import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/models/task.dart';

class TaskRepository {
  TaskRepository._();
  static final TaskRepository instance = TaskRepository._();

  SharedPreferences? _prefs;
  final List<Task> _tasks = [];

  final _saveLock = Object();

  List<Task> get tasks => List.unmodifiable(_tasks);

  Future<void> init(String? userEmail) async {
    _prefs = await SharedPreferences.getInstance();
    await loadTasks(userEmail);
  }

  String _getPrefsKey(String email) => 'todo_tasks_v1_$email';

  Future<void> loadTasks(String? email) async {
    _tasks.clear();
    if (email == null) return;
    final raw = _prefs!.getStringList(_getPrefsKey(email));
    if (raw != null) {
      _tasks.addAll(
        raw.map((e) {
          try {
            return Task.fromJson(e);
          } catch (_) {
            return null;
          }
        }).whereType<Task>(),
      );
    }
  }

  Future<void> _save(String email) async {
    if (_prefs == null || email == null) return;
    final encoded = _tasks.map((t) => t.toJson()).toList();
    await _prefs!.setStringList(_getPrefsKey(email), encoded);
  }

  Future<void> add(Task task, String email) async {
    _tasks.add(task);
    await _save(email);
  }

  Future<void> update(Task task, String email) async {
    final idx = _tasks.indexWhere((t) => t.id == task.id);
    if (idx != -1) {
      _tasks[idx] = task;
      await _save(email);
    }
  }

  Future<void> delete(String id, String email) async {
    _tasks.removeWhere((t) => t.id == id);
    await _save(email);
  }

  Future<void> clearAll(String email) async {
    _tasks.clear();
    await _save(email);
  }
}
