import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/models/task.dart';

class TaskRepository {
  TaskRepository._();
  static final TaskRepository instance = TaskRepository._();

  static const _prefsKey = 'todo_tasks_v1';

  final List<Task> _tasks = [];
  SharedPreferences? _prefs;
  final _saveLock = Object();

  List<Task> get tasks => List.unmodifiable(_tasks);

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    final raw = _prefs!.getStringList(_prefsKey);
    if (raw != null) {
      _tasks
        ..clear()
        ..addAll(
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

Future<void> _save() async {
  if (_prefs == null) throw StateError('Repository not initialized');

  final encoded = _tasks.map((t) => t.toJson()).toList();

  await _prefs!.setStringList(_prefsKey, encoded);
}



  Future<void> add(Task task) async {
    _tasks.add(task);
    await _save();
  }

  Future<void> update(Task task) async {
    // why do we use "task" instead of id? answer: because we need the whole updated task object
    final idx = _tasks.indexWhere((t) => t.id == task.id);
    if (idx != -1) {
      // what do we mean by -1 here? answer: not found
      _tasks[idx] = task;
      await _save();
    }
  }

  Future<void> delete(String id) async {
    // why do we use "id" instead of task? answer: to avoid passing the whole object when only the id is needed
    _tasks.removeWhere((t) => t.id == id);
    await _save();
  }

  Future<void> clearAll() async {
    _tasks.clear();
    await _save();
  }
}
