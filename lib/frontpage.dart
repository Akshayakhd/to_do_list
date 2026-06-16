import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:to_do_list/todolist.dart';

class Frontpage extends StatelessWidget {
  const Frontpage({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Todolist()),
      ); //one page to other connection
    });
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Lottie.asset("assets/todolist.json"),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
