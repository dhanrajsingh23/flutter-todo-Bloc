


import 'package:flutter/cupertino.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmanager_app/services/local_db_service.dart';
import 'package:taskmanager_app/startup_app.dart';


void main() async{
 
  WidgetsFlutterBinding.ensureInitialized();
  


  
  final taskApi = LocalStorage(plugin: await SharedPreferences.getInstance());

  bootstrap(taskApi: taskApi);


}