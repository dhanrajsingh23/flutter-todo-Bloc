

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taskmanager_app/bloc/task_bloc.dart';
import 'package:taskmanager_app/repository/task_repository.dart';



class DoneTaskBlocProvider extends StatelessWidget {
  const DoneTaskBlocProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TaskBloc>(
      create: (context) => TaskBloc(
        taskRepository: context.read<TaskRepository>()
        )..add(LoadTasksEvent()),
      child: DoneTaskPage(),
    );
  }
}

class DoneTaskPage extends StatelessWidget {
  const DoneTaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Done Task', style: GoogleFonts.inter(),),
      ),

            body: BlocBuilder<TaskBloc, TaskState>(
              builder: (context, state) {
                return ListView.builder(
                  itemCount: state.doneTask.length,
                  itemBuilder: (_, index) {
                    final task = state.doneTask[index];
                    return Dismissible(
                      key: Key(task.id),
                      onDismissed: (direction) {
                        context.read<TaskBloc>().add(DeleteTaskFromDoneTaskEvent(task));
                      },
                      child: Card(
                        child: ListTile(
                          title: Text(task.title, style: GoogleFonts.inter(),),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          );
  }
}