import 'package:flutter/material.dart';
import 'package:todolist/Components/my_drawer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Land"), centerTitle: true),
      drawer: MyDrawer(),
      body: const Center(
        child: Text(
          "Welcome to your SJ APP!",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
