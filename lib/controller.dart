import 'package:flutter/material.dart';
import 'package:to_do_list/model.dart';

class Todocontroller extends ChangeNotifier {
  List<todomodel> _todolist = []; //uses in controller
  List<todomodel> get todolist => _todolist; //uses in screen

  void addtodo(String titlewetyped) {
    _todolist.add(todomodel(title: titlewetyped));

    notifyListeners();
  }

  void delete_todo(todomodel todo) {
    _todolist.remove(todo);
    notifyListeners();
  }

  void complete_todo(todomodel todo) {
    todo.toggledone();
    notifyListeners();
  }
}
