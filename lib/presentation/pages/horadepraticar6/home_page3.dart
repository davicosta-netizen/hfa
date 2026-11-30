import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fundo azul claro suave idêntico ao da imagem
      backgroundColor: const Color(0xFFD6E4F0),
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
      body: ListView.builder(
        // Define a quantidade total solicitada de 20 produtos
        itemCount: 20, 
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            // Junta o texto fixo com o número do índice atual (0 a 19)
            title: Text(
              'Lista de produtos: $index',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
          );
        },
      ),
    );
  }
}
