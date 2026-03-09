


import 'package:flutter/cupertino.dart';
import 'package:taskmanager_app/model/task_model.dart';


class BottomSheetInfoTask extends StatelessWidget {
  const BottomSheetInfoTask({super.key, required this.task});
  final TaskModel task;

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
    child: ListView.builder(
      itemBuilder: (_,index){
        return Column(
          children: [
            Text(task.title),

          ],
        );
      }),
    );
  }
}