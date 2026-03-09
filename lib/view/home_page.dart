

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanager_app/bloc/task_bloc.dart';
import 'package:taskmanager_app/home/home_cubit.dart';
import 'package:taskmanager_app/repository/task_repository.dart';
import 'package:taskmanager_app/view/add_task_page.dart';
import 'package:taskmanager_app/view/done_task_page.dart';
import 'package:taskmanager_app/view/inbox_page.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TaskBloc(taskRepository: context.read<TaskRepository>(),),
      child: HomeBlocProvider(),
    );
  }
}


class HomeBlocProvider extends StatelessWidget {
  const HomeBlocProvider({super.key});

  @override
  Widget build(BuildContext context){
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: const HomeNavigationBar(),
    );
  }
}

class HomeNavigationBar extends StatefulWidget {
  const HomeNavigationBar({super.key});

  @override
  State<HomeNavigationBar> createState() => _HomeNavigationBarState();
}

class _HomeNavigationBarState extends State<HomeNavigationBar> {
  @override
  Widget build(BuildContext context) {
    final homeState = context.select((HomeCubit cubit) => cubit.state.tab);
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          context.read<HomeCubit>().setTab(HomeTab.values[index]);
        },
        indicatorColor: Colors.amber,
        selectedIndex: homeState.index,
        destinations:const <Widget>[
          NavigationDestination(
            selectedIcon: Icon(Icons.inbox_outlined),
            icon: Icon(Icons.inbox),
             label: 'Inbox'),

             NavigationDestination
             (
              icon: Icon(Icons.done_all),
              label: 'Done',
              selectedIcon: Icon(Icons.done_all_outlined),
              )
        ],
      ),
      floatingActionButton:  FloatingActionButton.extended(onPressed: (){
          Navigator.push(context, MaterialPageRoute(
            builder: (context) => const AddTaskBlocProvider()));
       },
        label: Text('Add Task'),
        icon: Icon(Icons.add),
        ),

      body: IndexedStack(
        index: homeState.index,
        children: [
          //Inbox page
          InboxBlocProvider(),
          
          //done page
          DoneTaskBlocProvider(),
        ],
      )
    );
  }
}