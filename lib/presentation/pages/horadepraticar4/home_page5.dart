import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF4A90E2), // Azul padrão do app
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
          // Bloco superior que expande para preencher o espaço restante
          Expanded(
            child: Container(
              color: const Color(0xFF40C4FF), // Ciano / Azul claro
              child: const Center(
                child: Text(
                  'Expandido',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
          // Bloco do meio com altura fixa de 100 pixels
          Container(
            height: 100,
            color: const Color(0xFF4A90E2), // Azul médio
            child: const Center(
              child: Text(
                '100',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          // Bloco inferior com altura fixa de 200 pixels
          Container(
            height: 200,
            color: const Color(0xFF3F51B5), // Indigo / Azul escuro
            child: const Center(
              child: Text(
                '200',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
