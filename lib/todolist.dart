import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/controller.dart';

class Todolist extends StatelessWidget {
  TextEditingController addtask = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final datastored = context.watch<Todocontroller>();
    return Scaffold(
      body: ListView.builder(
        itemCount: datastored.todolist.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Checkbox(
              activeColor: const Color.fromARGB(255, 48, 90, 50),
              checkColor: const Color.fromARGB(255, 228, 235, 228),
              value: datastored.todolist[index].isdone,
              onChanged: (value) {
                context.read<Todocontroller>().complete_todo(
                  datastored.todolist[index],
                );
              },
            ),
            title: Text(
              datastored.todolist[index].title,
              style: TextStyle(
                decoration: datastored.todolist[index].isdone
                    ? TextDecoration.lineThrough
                    : null,
              ),
            ),
            trailing: IconButton(
              onPressed: () {
                context.read<Todocontroller>().delete_todo(
                  datastored.todolist[index],
                );
              },
              icon: Icon(Icons.delete),
            ),
          );
        },
      ),
      backgroundColor: const Color.fromARGB(255, 197, 219, 213),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 93, 135, 124),
        title: Center(
          child: Text(
            "TO DO LISTS 📋",
            style: TextStyle(
              color: const Color.fromARGB(255, 255, 255, 255),
              fontSize: 18,
              fontStyle: FontStyle.normal,
              fontWeight: FontWeight.normal,
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 59, 97, 87),
        child: Icon(Icons.add, color: const Color.fromARGB(255, 255, 255, 255)),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                backgroundColor: const Color.fromARGB(255, 59, 97, 87),
                //title: Text("Add to the list"),
                content: Column(
                  mainAxisSize: .min,
                  children: [
                    Text(
                      "ADD TASK",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: addtask,
                      decoration: InputDecoration(
                        hintText: "Task",
                        fillColor: const Color.fromARGB(255, 166, 174, 173),
                        filled: true,
                      ),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 41, 85, 76),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        context.read<Todocontroller>().addtodo(addtask.text);
                        addtask.clear();
                        Navigator.pop(context);
                      },
                      child: Text("Add ✅"),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
