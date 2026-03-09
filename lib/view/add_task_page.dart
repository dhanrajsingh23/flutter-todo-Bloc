





import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanager_app/bloc/task_bloc.dart';
import 'package:taskmanager_app/repository/task_repository.dart';



class AddTaskBlocProvider extends StatelessWidget {
  const AddTaskBlocProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TaskBloc>(
      create: (context) => TaskBloc(taskRepository: context.read<TaskRepository>()),
      child: AddTaskPage(),
    );
  }
}


class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
 
  late TextEditingController _controller;
  String? analyzeText;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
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
        title: const Text('Add Task'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          return Column(
            children: [
              Padding(
                      padding: EdgeInsetsGeometry.all(10),
                      child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text('Enter your task'
              ),
                      ),
                      onSubmitted: (value){
                        final taskText = _controller.text;
                    
                        if(taskText.isNotEmpty){
                          Navigator.pop(context);
                          //log(taskText);
                          context.read<TaskBloc>().add(AddTaskEvent(taskText));


                        }
                      },
                      ),
                  ),

                  SizedBox(height: 20,),
                Expanded(
                  child: Padding(padding: EdgeInsetsGeometry.all(10),
                  child: ListView.builder(
                    itemCount: state.tasks.length,
                    itemBuilder: (_,index){
                      final task = state.tasks[index];
                      return Column(
                        children: [
                          Text(task.title),
                        ],
                      );
                    }
                    )
                  ),
                )
                  
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(onPressed: () {
                    final taskText = _controller.text;
                    
                    if(taskText.isNotEmpty){
                      //Navigator.pop(context);
                      //log(taskText);
                      context.read<TaskBloc>().add(AddTaskEvent(taskText));

                    }
                  },
                  child: Icon(Icons.add),
                  ),
    );
  }
}