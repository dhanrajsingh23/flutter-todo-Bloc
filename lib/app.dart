
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanager_app/repository/task_repository.dart';
import 'package:taskmanager_app/view/home_page.dart';


class App extends StatelessWidget {
  const App({super.key, required this.taskRepo});

  final TaskRepository Function() taskRepo;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<TaskRepository>(
      create: (_) => taskRepo(),
      dispose: (repository) => repository.dispose(),
      child: const AppView(),
      );
  }
}


class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     builder: DevicePreview.appBuilder,
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}