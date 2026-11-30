import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  // Lista com os textos da imagem
  final List<String> itens = ['Letra A', 'Letra B', 'Letra C'];

  // Lista com as cores correspondentes de cada item
  final List<Color> cores = [
    Colors.red,   // Cor para Letra A
    Colors.blue,  // Cor para Letra B
    Colors.green, // Cor para Letra C
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fundo levemente azulado/acinzentado como o da imagem
      backgroundColor: const Color(0xFFE3F2FD), 
      appBar: AppBar(
        backgroundColor: Colors.blue,
        // Remove a sombra para ficar plano como na imagem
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
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: itens.length,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            height: 55,
            // Define a cor dinamicamente com base no índice do item
            color: cores[index], 
            child: Center(
              child: Text(
                itens[index],
                style: const TextStyle(
                  fontSize: 18, 
                  color: Colors.black, // Texto em preto como na imagem
                ),
              ),
            ),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return const SizedBox(
            height: 12, // Espaçamento entre os blocos
          );
        },
      ),
    );
  }
}
