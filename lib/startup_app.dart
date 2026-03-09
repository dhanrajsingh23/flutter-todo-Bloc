import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:taskmanager_app/app.dart';
import 'package:taskmanager_app/bloc_observer.dart';
import 'package:taskmanager_app/repository/task_repository.dart';
import 'package:taskmanager_app/services/local_db_service.dart';

void bootstrap({required LocalStorage taskApi}) {
  Bloc.observer = const AppBlocObserver();

  runApp(App(taskRepo: () => TaskRepository(localStorage: taskApi)));
}
