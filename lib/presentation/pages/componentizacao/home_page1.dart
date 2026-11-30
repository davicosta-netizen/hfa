import 'package:exemplo1/presentation/pages/componentizacao/customcontainer.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 73, 55, 202),
        title: const Text(
          'MEU APP',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
               CustomContainer(color: Colors.red),
               CustomContainer(color: Colors.green),
                CustomContainer(color: Colors.blue),
              ],
            ),
             Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomContainer(color: Colors.red),
                CustomContainer(color: Colors.green),
                CustomContainer(color: Colors.blue),
              ],
            ),
             Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomContainer(color: Colors.red),
                CustomContainer(color: Colors.green),
                CustomContainer(color: Colors.blue),
              ],
            ),
          ],
        ),
      ),
    );
  }
}