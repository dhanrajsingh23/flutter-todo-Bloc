import 'package:uuid/uuid.dart';
import 'package:equatable/equatable.dart';

class TaskModel extends Equatable {
  TaskModel({
    required this.title,
    String? id,
    this.date = '',
    this.time = '',
    this.isCompleted = false,
  }): id = id ?? const Uuid().v4();

  final String id;
  final String title;
  final String date;
  final String time;
  final bool isCompleted;

  factory TaskModel.fromJson(Map<String, dynamic> json){
    return TaskModel(
      title: json['title'],
      date: json['date'],
      time: json['time']
    );
  }

  Map<String, dynamic> toJson() => {'title': title, 'date': date, 'time': time};

  TaskModel copyWith({
    String? id,
    String? title,
    String? date,
    String? time,
    bool? isCompleted,
  }){
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      time: time ?? this.time,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }



  @override
  List<Object> get props => [title, id, date,time];
}