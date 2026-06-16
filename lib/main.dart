import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/controller.dart';
import 'package:to_do_list/frontpage.dart';
import 'package:to_do_list/todolist.dart';

void main() {
  runApp(
     ChangeNotifierProvider(
      create: (context) => Todocontroller(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Frontpage(), // ✅ splash/front page first
      ),
    ),
  );
}
