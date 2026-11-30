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
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(5),
            child: ListTile(
              leading: Icon(Icons.flight),
              title: Text('Avião'),
              subtitle: Text('Mais informações'),
              trailing: Icon(Icons.done),
              hoverColor: Colors.blue,
              tileColor: Colors.orange,
              onTap: null,
            ),
          ),
          Container(
            margin: const EdgeInsets.all(5),
            child: ListTile(
              leading: Icon(Icons.directions),
              title: Text('Ônibus'),
              subtitle: Text('Mais informações'),
              trailing: Icon(Icons.done),
              hoverColor: Colors.blue,
              tileColor: Colors.orange,
              onTap: null,
            ),
          ),
        ],
      ),
    );
  }
}
