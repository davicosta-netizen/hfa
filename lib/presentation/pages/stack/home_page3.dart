import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffdbe5f7), // Fundo azul claro do app
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'MEU APP',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        alignment: AlignmentDirectional.center, // Centraliza todos os filhos da Stack
        children: [
          // Quadrado Preto
          Container(
            color: Colors.black,
            width: 300,
            height: 300,
          ),
          // Quadrado Vermelho
          Container(
            color: const Color(0xffe24a3b), // Vermelho da imagem
            width: 150,
            height: 150,
          ),
          // Quadrado Azul
          Container(
            color: const Color(0xff4296f4), // Azul da imagem
            width: 75,
            height: 75,
          ),
          // Quadrado Amarelo
          Container(
            color: const Color(0xfff4db42), // Amarelo da imagem
            width: 37,
            height: 37,
          ),
        ],
      ),
    );
  }
}
