
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:taskmanager_app/bloc/task_bloc.dart';
import 'package:taskmanager_app/repository/task_repository.dart';
import 'package:taskmanager_app/view/bottomsheetchange_page.dart';

import 'package:taskmanager_app/view/edit_page.dart';


class InboxBlocProvider extends StatelessWidget {
  const InboxBlocProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TaskBloc>(
      create: (context) =>
          TaskBloc(taskRepository: context.read<TaskRepository>())
            ..add(LoadTasksEvent()),
      child: InboxPageList(),
    );
  }
}

class InboxPageList extends StatelessWidget {
  const InboxPageList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

        appBar: AppBar(title: Text('Inbox', style: GoogleFonts.inter(),),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(onPressed: (){
            context.read<TaskBloc>().add(ClearAllTaskEvent());
          }, icon: Icon(Icons.delete_forever),)
        ],
        ),

       body : BlocListener<TaskBloc, TaskState>(
        listenWhen: (previous, current) =>
            previous.status != current.status,
        listener: (context, state) {
          if(state.status == TaskStatus.loading) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Loading tasks...')),
            );
          } 
        },
        child: BlocBuilder<TaskBloc, TaskState>(
          builder: (context, state) {
            return 
             ListView.builder(
                itemCount: state.tasks.length,
                itemBuilder: (_, index) {
                  final task = state.tasks[index];
                  return Dismissible(
                    background: Container(
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    ),
                    key: Key(task.id),
                    onDismissed: (direction) => context.read<TaskBloc>().add(DoneTaskItemEvent(task)),
                    child: Card(
                      child: SizedBox(
                        height: 60,
                        child: ListTile(
                          leading: Container(
                            width: 5,
                            height: 30,
                            decoration: BoxDecoration(
                              color: Colors.amber,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          title: Text(task.title, style:GoogleFonts.inter(fontSize: 15),),
                          trailing: IconButton(onPressed: (){
                            Navigator.push(context, MaterialPageRoute(
                              builder: (context) => EditTaskBlocProvider(task: task)));
                          }, icon: Icon(Icons.edit)),
                          onTap: (){
                            Scaffold.of(context).showBottomSheet((BuildContext content){
                              return SizedBox(
                                width: 500,
                                child: BottomSheetInfoTask(task: task),
                                
                              );
                            } , showDragHandle: true);
                          },
                          
                        ),
                      ),
                    ),
                  );
                },
              );
        
          },
        ),
      ),
    );
  }
}
