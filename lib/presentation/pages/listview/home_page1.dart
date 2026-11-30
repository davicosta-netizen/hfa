import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<String> itens = [
    'Item 1', 'Item 2', 'Item 3', 'Item 4', 
    'Item 5', 'Item 6', 'Item 7', 'Item 8', 
    'Item 9', 'Item 10'
  ];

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
      body: ListView.separated(
        padding: const EdgeInsets.all(8),
        itemCount: itens.length,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            height: 50,
            color: Colors.orange,
            child: Center(
              child: Text(
                itens[index],
                style: const TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          );
        },
        // ADICIONE ESTE BLOCO ABAIXO PARA CRIAR O ESPAÇAMENTO ENTRE OS ITENS
        separatorBuilder: (BuildContext context, int index) {
          return const SizedBox(
            height: 8, // Define a altura do espaço branco entre cada card laranja
          );
        },
      ),
    );
  }
}


