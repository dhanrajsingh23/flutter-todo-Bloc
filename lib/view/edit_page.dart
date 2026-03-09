

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taskmanager_app/bloc/task_bloc.dart';
import 'package:taskmanager_app/model/task_model.dart';
import 'package:taskmanager_app/repository/task_repository.dart';


class EditTaskBlocProvider extends StatelessWidget {
  const EditTaskBlocProvider({super.key, required this.task});
  final TaskModel task;
  @override
  Widget build(BuildContext context) {
    return BlocProvider<TaskBloc>(create: (context) => TaskBloc(
      taskRepository: context.read<TaskRepository>(),
    ),
    child: EditPage(task: task,),
    );
  }
}

class EditPage extends StatefulWidget {
  const EditPage({super.key, this.task});
  final TaskModel? task;

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {

  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.task?.title ?? '');
    
  }

 @override
 void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Task'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text('Edit your task'),
              ),
            ),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(onPressed: (){
        context.read<TaskBloc>().add(EditTaskEvent(widget.task!.copyWith(
          title: _controller.text
        )));
        Navigator.pop(context);
      },
       label: Text('Save Task', style: GoogleFonts.inter(),)
       ),
    );
  }
}