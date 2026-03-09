
import 'package:rxdart/rxdart.dart';
import 'package:taskmanager_app/model/task_model.dart';
import 'package:taskmanager_app/services/local_db_service.dart';

class TaskRepository {
  const TaskRepository({
    required LocalStorage localStorage,
  }): _localDb = localStorage;

  final LocalStorage _localDb;

  Stream<(List<TaskModel>, List<TaskModel>)> getAllTask(){
    return Rx.combineLatest2(
      _localDb.getTask(),
      _localDb.getDoneTask(),
       (tasks, done) => (tasks, done),
       );
  }
  
  

  Future<void> addTask(TaskModel task) => _localDb.saveTask(task);

  Future<void> deleteTask(String id) => _localDb.deleteTask(id);

  Future<void> editTask(TaskModel task) => 
    _localDb.editTask(task);

  Future<void> doneTaskItem(String id) => _localDb.doneTaskItem(id);

  Future<void> deleteTaskFromDoneTask(String id) => _localDb.deleteTaskFromDoneTask(id);

  Future<void> clearAllTask() => _localDb.clearAllTask();

  Future<void> clearAllDoneTask() => _localDb.clearAllDoneTask();

  void dispose() => _localDb.dispose();
}