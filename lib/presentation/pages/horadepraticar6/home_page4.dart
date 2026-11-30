import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        title: const Text(
          'MEU APP',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: GridView.count(
        crossAxisCount: 2, // Define que a grade terá duas colunas
        crossAxisSpacing: 8, // Espaçamento horizontal entre os blocos
        mainAxisSpacing: 8, // Espaçamento vertical entre os blocos
        padding: const EdgeInsets.all(8), // Margem ao redor de toda a grade
        children: [
          // 1. Bloco Amarelo (Sofá)
          Container(
            color: Colors.amber,
            child: const Icon(Icons.weekend, size: 70, color: Colors.black),
          ),
          
          // 2. Bloco Verde (Pessoa)
          Container(
            color: Colors.green,
            child: const Icon(Icons.person, size: 70, color: Colors.black),
          ),
          
          // 3. Bloco Vermelho (Carro)
          Container(
            color: Colors.red,
            child: const Icon(Icons.car_repair, size: 70, color: Colors.black),
          ),
          
          // 4. Bloco Azul (Livro)
          Container(
            color: Colors.blue,
            child: const Icon(Icons.book, size: 70, color: Colors.black),
          ),
          
          // 5. Bloco Roxo (Configurações)
          Container(
            color: Colors.purple,
            child: const Icon(Icons.settings, size: 70, color: Colors.black),
          ),
          
          // 6. Bloco Marrom (Wi-Fi)
          Container(
            color: Colors.brown,
            child: const Icon(Icons.wifi, size: 70, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
