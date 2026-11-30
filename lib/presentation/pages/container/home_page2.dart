import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffdbe5f7), 
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'MEU APP',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Container(
          width: 310,
          height: 310,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.yellow, 
            border: Border.all(
              color: Colors.red, 
              width: 4,          
            ),
            borderRadius: BorderRadius.circular(20), 
          ),
          child: const Text(
            'Olá Mundo!',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
