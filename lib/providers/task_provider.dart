import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:todo_app/models/task.dart';
import 'package:todo_app/repositories/task_repository.dart';
import 'package:todo_app/providers/auth_provider.dart';

// issue with flutter_riverpod and legacy imports

final taskProvider =
    StateNotifierProvider<TaskController, List<Task>>((ref) {
  final user = ref.watch(authProvider); // current logged-in user
  if (user == null) {
    throw StateError('No logged-in user for tasks!');
  }
  return TaskController(userEmail: user.email);
});


class TaskController extends StateNotifier<List<Task>> {
  final String userEmail;

  TaskController({required this.userEmail}) : super([]) {
    // Load tasks for this user
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    await TaskRepository.instance.loadTasks(userEmail);
    state = TaskRepository.instance.tasks;
  }

  Future<void> addTask(String title) async {
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      createdAt: DateTime.now(),
      isDone: false,
    );
    await TaskRepository.instance.add(task, userEmail);
    state = [...state, task];
  }

  Future<void> toggleTask(String id) async {
    final idx = state.indexWhere((t) => t.id == id);
    if (idx != -1) {
      final toggled = state[idx].copyWith(isDone: !state[idx].isDone);
      await TaskRepository.instance.update(toggled, userEmail);
      final newState = [...state];
      newState[idx] = toggled;
      state = newState;
    }
  }

  Future<void> updateTask(String id, String newTitle) async {
    final idx = state.indexWhere((t) => t.id == id);
    if (idx != -1) {
      final updated = state[idx].copyWith(title: newTitle);
      await TaskRepository.instance.update(updated, userEmail);
      final newState = [...state];
      newState[idx] = updated;
      state = newState;
    }
  }

  Future<void> deleteTask(String id) async {
    await TaskRepository.instance.delete(id, userEmail);
    state = state.where((t) => t.id != id).toList();
  }

  Future<void> clearAll() async {
    await TaskRepository.instance.clearAll(userEmail);
    state = [];
  }
}
