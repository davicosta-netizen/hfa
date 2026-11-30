import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'MEU APP',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: const Column(
        children: [
          Card(
            elevation: 5,
            color: Colors.orange,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                "AULAS DE DART",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ),
          Card(
            elevation: 5,
            color: Colors.orange,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                "AULAS DE FLUTTER",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
