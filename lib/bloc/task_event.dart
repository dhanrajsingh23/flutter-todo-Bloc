part of 'task_bloc.dart';



sealed class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object> get props => [];
}

final class LoadTasksEvent extends TaskEvent {
  const LoadTasksEvent();
}

final class AddTaskEvent extends TaskEvent {
  const AddTaskEvent(this.task);

  final String task;

  @override
  List<Object> get props => [task];
}

final class DeleteTaskEvent extends TaskEvent {
  const DeleteTaskEvent(this.task);
  final TaskModel task;
  @override
  List<Object> get props => [task];
}

final class EditTaskEvent extends TaskEvent {
  const EditTaskEvent(this.task);
  final TaskModel task;
  @override
  List<Object> get props => [task];
}

final class DoneTaskItemEvent extends TaskEvent {
  const DoneTaskItemEvent(this.task);
  final TaskModel task;
  @override
  List<Object> get props => [task];
}

final class DeleteTaskFromDoneTaskEvent extends TaskEvent {
  const DeleteTaskFromDoneTaskEvent(this.task);
  final TaskModel task;
  @override
  List<Object> get props => [task];
}

final class ClearAllTaskEvent extends TaskEvent {
  const ClearAllTaskEvent();
}

final class ClearAllDoneTaskEvent extends TaskEvent {
  const ClearAllDoneTaskEvent();
}



