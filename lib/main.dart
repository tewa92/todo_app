import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/repositories/task_repository.dart';
import 'package:todo_app/screens/home_screen.dart';
import 'package:todo_app/theme/app_theme.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize the singleton repository(loads saved tasks from persistent storage
  await TaskRepository.instance.init();
  runApp( ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Tasks',
      theme: AppTheme.light(),
      home: const HomeScreen(),
    );
  }
}
