import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/repositories/task_repository.dart';
import 'package:todo_app/repositories/auth_repository.dart';
import 'package:todo_app/screens/home_screen.dart';
import 'package:todo_app/theme/app_theme.dart';
import 'app.dart';


Future<void> main() async {
  // THIS INITIALIZED 
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize the singleton repository(loads saved tasks from persistent storage
  await TaskRepository.instance.init(AuthRepository.instance.currentUser?.email);
  await AuthRepository.instance.init();
  runApp(const ProviderScope(child:  App()));
}
