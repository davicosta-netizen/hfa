import 'package:flutter/material.dart';

// Definindo o nome da classe exatamente como HomePage
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Cor de fundo cinza-azulada (Blue Grey) correspondente ao print
      backgroundColor: const Color(0xFF607D8B), 
      appBar: AppBar(
        // Cor do AppBar escura correspondente ao print
        backgroundColor: const Color(0xFF263238), 
        title: const Text(
          "Meu Primeiro App",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false, 
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
        //'https://github.com/polimorfismo/assets-curso-flutter-e-dart/blob/main/imagens/rubi.png'
        ),
      ),
    );
  }
}
