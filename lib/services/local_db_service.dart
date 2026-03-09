

import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:developer';

import 'package:taskmanager_app/model/task_model.dart';

class LocalStorage {
  LocalStorage({
    required SharedPreferences plugin,
  }): _plugin = plugin {
    init();
    initDone();
  }

  final SharedPreferences _plugin;

  late final _taskStreamController = BehaviorSubject<List<TaskModel>>.seeded(const []);
  late final _doneTaskStreamController = BehaviorSubject<List<TaskModel>>.seeded(const []);

  final kTaskCollectionKey = 'task_collection_key';
  final kDoneTaskCollectionKey = 'done_task_collection_key';

  String? getValue(String key) {
    return _plugin.getString(key);
  }

  Future<void> setValue(String key, String value){
    return _plugin.setString(key, value);
  }


// Initialize tasks from local storage
  void init() {
    final taskJson = getValue(kTaskCollectionKey);
    if(taskJson != null){
      final tasks = List<Map<dynamic, dynamic>>.from(
        json.decode(taskJson) as List
      ).map((jsonMap) => TaskModel.fromJson(Map<String, dynamic>.from(jsonMap))).toList();
      _taskStreamController.add(tasks);
    }else {
      _taskStreamController.add(const []);
    }
  }

// Initialize done tasks from local storage
  void initDone() {
    final doneTaskJson = getValue(kDoneTaskCollectionKey);
    if(doneTaskJson != null){
      final doneTask = List<Map<dynamic, dynamic>>.from(
        json.decode(doneTaskJson) as List
      ).map((jsonMap) => TaskModel.fromJson(Map<String, dynamic>.from(jsonMap))).toList();
      _doneTaskStreamController.add(doneTask);
      log('this is done task list from init done: $doneTask');
    }else {
      _doneTaskStreamController.add(const []);
    }
  }
 
  // Get streams of tasks and done tasks
  Stream<List<TaskModel>> getTask() => _taskStreamController.asBroadcastStream();
  Stream<List<TaskModel>> getDoneTask() => _doneTaskStreamController.asBroadcastStream();

 // Save a task
  Future<void> saveTask(TaskModel task)async{
    final tasks = [..._taskStreamController.value];
    final taskIndex = tasks.indexWhere((t) => t.id == task.id);
    if(taskIndex >= 0){
      tasks[taskIndex] = task;
    }else {
      tasks.add(task);
    }
    _taskStreamController.add(tasks);
    final jsonString = jsonEncode(tasks.map((task) => task.toJson()).toList());
    return setValue(kTaskCollectionKey, jsonString);
  }

  // Delete a task
  Future<void> deleteTask(String id) {
    final tasks = [..._taskStreamController.value];
    final taskIndex = tasks.indexWhere((t) => t.id == id);
    if(taskIndex == -1) {
      throw Exception('Task with id $id not found');
    }else {
      tasks.removeAt(taskIndex);
      _taskStreamController.add(tasks);
      return setValue(kTaskCollectionKey, json.encode(tasks));
    }
  }
 
 // Edit a task
  Future<void> editTask(TaskModel task,) {
   final tasks = [..._taskStreamController.value];
   final taskIndex = tasks.indexWhere((t) => t.id == task.id);
   if (taskIndex >= 0) {
      tasks[taskIndex] = task;
   }else {
      throw Exception('Task with id ${task.id} not found');
   }
   _taskStreamController.add(tasks);
   final jsonString = jsonEncode(tasks.map((task) => task.toJson()).toList());
   return setValue(kTaskCollectionKey, jsonString);
  }

 // move task to done task
  Future<void> doneTaskItem(String id) async{
    final task = [..._taskStreamController.value];
    final doneTask = [..._doneTaskStreamController.value];
    final taskIndex = task.indexWhere((t) => t.id == id);
   if(taskIndex == -1) {
      throw Exception('Task with id $id not found');
   }else {
    final completedTask = task[taskIndex].copyWith(isCompleted: true);
    doneTask.add(completedTask);
    task.removeAt(taskIndex);
   }
    _taskStreamController.add(task);
    _doneTaskStreamController.add(doneTask);
    await setValue(kTaskCollectionKey, json.encode(task));

  }

  // delete done task
 Future<void> deleteTaskFromDoneTask(String id) async{
  final doneTask = [..._doneTaskStreamController.value];
  final taskIndex = doneTask.indexWhere((t) => t.id == id);
  if(taskIndex == -1){
    throw Exception('Task with id $id not found');
  }else {
    doneTask.removeAt(taskIndex);
    _doneTaskStreamController.add(doneTask);
    return setValue(kDoneTaskCollectionKey, json.encode(doneTask));
  }
 }

// clear all tasks
 Future<void> clearAllTask() async{
  _taskStreamController.add(const []);
  return setValue(kTaskCollectionKey, json.encode([]));
 }

// clear all done tasks
 Future<void> clearAllDoneTask() async{
  _doneTaskStreamController.add(const []);
  return setValue(kDoneTaskCollectionKey, json.encode([]));
 }

 void dispose() {
  _taskStreamController.close();
  _doneTaskStreamController.close();
 }

}