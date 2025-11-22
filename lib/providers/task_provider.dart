import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:todo_app/models/task.dart';
import 'package:todo_app/repositories/task_repository.dart';

// issue with flutter_riverpod and legacy imports

final taskProvider = StateNotifierProvider<TaskController, List<Task>>(
  (ref) => TaskController(),
);

class TaskController extends StateNotifier<List<Task>> {
  TaskController() : super(TaskRepository.instance.tasks);

  Future<void> addTask(String title) async {
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      createdAt: DateTime.now(),
      isDone: false,
    );
    await TaskRepository.instance.add(task);
    state = [...state, task];
  }

  Future<void> toggleTask(String id) async {
    final idx = state.indexWhere((t) => t.id == id);
    if (idx != -1) {
      final toggled = state[idx].copyWith(isDone: !state[idx].isDone);
      await TaskRepository.instance.update(toggled);
      final newState = [...state];
      newState[idx] = toggled;
      state = newState;
    }
  }

  Future<void> updateTask(String id, String newTitle) async {
    final idx = state.indexWhere((t) => t.id == id);
    if (idx != -1) {
      final updated = state[idx].copyWith(title: newTitle);
      await TaskRepository.instance.update(updated);
      final newState = [...state];
      newState[idx] = updated;
      state = newState;
    }
  }


  Future<void> deleteTask(String id) async {
    await TaskRepository.instance.delete(id);
    state = state.where((t) => t.id != id).toList();
  }

  Future<void> clearAll() async {
    await TaskRepository.instance.clearAll();
    state = [];
  }
}
