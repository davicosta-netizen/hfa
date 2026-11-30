import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fundo cinza claro igual ao da imagem
      backgroundColor: const Color(0xFFE0E0E0), 
      appBar: AppBar(
        // Azul claro correspondente à imagem
        backgroundColor: const Color(0xFF4A90E2), 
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
            // PRIMEIRA COLUNA (Esquerda)
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  color: const Color(0xFFE74C3C), // Vermelho / Alaranjado
                  width: 100,
                  height: 100,
                ),
                Container(
                  color: const Color(0xFF3498DB), // Azul
                  width: 100,
                  height: 100,
                ),
                Container(
                  color: const Color(0xFF2ECC71), // Verde
                  width: 100,
                  height: 100,
                ),
              ],
            ),
            // SEGUNDA COLUNA (Meio)
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  color: const Color(0xFFF1C40F), // Amarelo
                  width: 100,
                  height: 100,
                ),
                Container(
                  color: const Color(0xFFE91E63), // Rosa / Magenta
                  width: 100,
                  height: 100,
                ),
                Container(
                  color: const Color(0xFFE67E22), // Laranja
                  width: 100,
                  height: 100,
                ),
              ],
            ),
            // TERCEIRA COLUNA (Direita)
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  color: const Color(0xFF9B59B6), // Roxo
                  width: 100,
                  height: 100,
                ),
                Container(
                  color: const Color(0xFF795548), // Marrom
                  width: 100,
                  height: 100,
                ),
                Container(
                  color: Colors.black, // Preto
                  width: 100,
                  height: 100,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
