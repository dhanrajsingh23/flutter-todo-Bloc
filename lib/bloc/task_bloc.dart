



import 'dart:developer';


import 'package:equatable/equatable.dart';
import 'package:bloc/bloc.dart';
import 'package:taskmanager_app/model/task_model.dart';
import 'package:taskmanager_app/repository/task_repository.dart';
//import 'package:productivity_flutter/sevices/online_services.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc({
    required TaskRepository taskRepository
    }): _taskRepository = taskRepository,
     super(const TaskState()) {
      on<LoadTasksEvent>(_onLoadTasksEvent);
      on<AddTaskEvent>(_onAddTaskEvent);
      on<DeleteTaskEvent>(_onDeleteTaskEvent);
      on<EditTaskEvent>(_onEditTaskEevent);
      on<DoneTaskItemEvent>(_onDoneTaskItemEvent);
      on<DeleteTaskFromDoneTaskEvent>(_onDeleteTaskFromDoneTaskEvent);
      on<ClearAllTaskEvent>(_onClearAllTaskEvent);
      on<ClearAllDoneTaskEvent>(_onCLearAllDoneTaskEvent);
     }

     final TaskRepository _taskRepository;

     Future<void> _onLoadTasksEvent(
      LoadTasksEvent event,
      Emitter<TaskState> emit,
     )async{
      emit(state.copyWith(status: () => TaskStatus.loading));

      await emit.forEach(_taskRepository.getAllTask(),
       onData: (task) => state.copyWith(
        status: () => TaskStatus.success,
        tasks: () => task.$1,
        doneTask: () => task.$2,
       ),
       onError: (_, _) => state.copyWith(
        status: () => TaskStatus.failure
       )
      );

     }

     Future<void> _onAddTaskEvent(
      AddTaskEvent event,
      Emitter<TaskState> emit
     )async{
          //log(event.task);
         
          //log('$taskModelOutput');
         emit(state.copyWith(status: () => TaskStatus.loading));
          final TaskModel newTask = TaskModel(title: event.task);
          await _taskRepository.addTask(newTask);
          emit(state.copyWith(status: () => TaskStatus.success));
     }

     Future<void> _onDeleteTaskEvent(
      DeleteTaskEvent event,
      Emitter<TaskState> emit
     )async{
          emit(state.copyWith(lastDeletedTask: () => event.task,));
          await _taskRepository.deleteTask(event.task.id);
     }

     Future<void> _onEditTaskEevent(
      EditTaskEvent event,
      Emitter<TaskState> emit
     )async{
      final TaskModel updatedTasks = TaskModel(title: event.task.title,
      id: event.task.id
      );
      await _taskRepository.editTask(updatedTasks);
     }

     Future<void> _onDoneTaskItemEvent(
      DoneTaskItemEvent event,
      Emitter<TaskState> emit
     )async{
      log(event.task.id);
      log(event.task.title);
      emit(state.copyWith(status: () => TaskStatus.loading));
      await _taskRepository.doneTaskItem(event.task.id);
      emit(state.copyWith(
        status: () => TaskStatus.success));
     }

    Future<void> _onDeleteTaskFromDoneTaskEvent(
      DeleteTaskFromDoneTaskEvent event,
      Emitter<TaskState> emit
    )async{
      emit(state.copyWith(lastDeletedTask: () => event.task,));
      await _taskRepository.deleteTaskFromDoneTask(event.task.id);
      emit(state.copyWith(status: () => TaskStatus.success));
    }

    Future<void> _onClearAllTaskEvent(
      ClearAllTaskEvent event,
      Emitter<TaskState> emit
    )async{
      emit(state.copyWith(status: () => TaskStatus.loading));
      await _taskRepository.clearAllTask();
      emit(state.copyWith(status: () => TaskStatus.success));
    }

    Future<void> _onCLearAllDoneTaskEvent(
      ClearAllDoneTaskEvent event,
      Emitter<TaskState> emit
    )async{
      emit(state.copyWith(status: () => TaskStatus.loading));
      await _taskRepository.clearAllDoneTask();
      emit(state.copyWith(status: () => TaskStatus.success));
    }




    
}

