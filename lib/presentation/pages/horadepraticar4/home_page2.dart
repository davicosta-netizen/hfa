import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fundo cinza claro que aparece nas divisões
      backgroundColor: const Color(0xFFE0E0E0), 
      appBar: AppBar(
        backgroundColor: const Color(0xFF4A90E2), // Mesmo azul do topo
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
        // Faz com que todos os filhos estiquem horizontalmente até as bordas
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 8.0), // Espaçamento inferior
              color: const Color(0xFFE74C3C), // Vermelho
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 8.0),
              color: const Color(0xFF3498DB), // Azul
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 8.0),
              color: const Color(0xFF2ECC71), // Verde
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 8.0),
              color: const Color(0xFFF1C40F), // Amarelo
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 8.0),
              color: const Color(0xFFE91E63), // Rosa / Magenta
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 8.0),
              color: const Color(0xFFE67E22), // Laranja
            ),
          ),
        ],
      ),
    );
  }
}
