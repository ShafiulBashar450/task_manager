import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:tasfk_manager/app.dart';
import 'package:tasfk_manager/providers/auth_provider.dart';
import 'package:tasfk_manager/providers/network_provider.dart';
import 'package:tasfk_manager/providers/task_provider.dart';

void main(){
runApp(
  MultiProvider(providers: [
    ChangeNotifierProvider(create: (_)=> AuthProvider()),
    ChangeNotifierProvider(create: (_)=> NetworkProvider()),
    ChangeNotifierProvider(create: (_)=> TaskProvider())

  ],
  child: TaskManagerApp(),
  )
);
}