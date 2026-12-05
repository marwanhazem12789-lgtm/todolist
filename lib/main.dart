import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist/Provider/Todo_Provider.dart';
import 'package:todolist/Views/ToDo_Screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      home: MultiProvider(
        providers: [
    ChangeNotifierProvider(create: (context) => TodoProvider(),)
        ],
        child: TodoScreen()),
      debugShowCheckedModeBanner:false,
    );
  }
  /////////
}

