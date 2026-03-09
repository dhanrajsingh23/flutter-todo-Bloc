part of 'task_bloc.dart';

enum TaskStatus {initial, loading, success, failure}

class TaskState extends Equatable {
  const TaskState({
    this.status = TaskStatus.initial,
    this.tasks = const [],
    this.doneTask = const [],
    this.lastDeletedTask,
  });

  final TaskStatus status;
  final List<TaskModel> tasks;
  final List<TaskModel> doneTask;
  final TaskModel? lastDeletedTask;

  TaskState copyWith({
    TaskStatus Function()? status,
    List<TaskModel> Function()? tasks,
    List<TaskModel> Function()? doneTask,
    TaskModel? Function()? lastDeletedTask,
  }){
    return TaskState(
      status: status != null ? status() : this.status,
      tasks: tasks != null ? tasks() : this.tasks,
      doneTask: doneTask != null ? doneTask() : this.doneTask,
      lastDeletedTask: lastDeletedTask != null ? lastDeletedTask() : this.lastDeletedTask,
    );
  }

  @override
  List<Object?> get props => [status, tasks, lastDeletedTask, doneTask];
}