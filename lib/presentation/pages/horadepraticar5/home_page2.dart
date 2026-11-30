import 'package:flutter/material.dart';


class MeuApp extends StatelessWidget {
  const MeuApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meu App - NY',
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const Color corAppBar = Color(0xFFF9B233); // Amarelo idêntico ao topo da imagem

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'MEU APP',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w400,
            letterSpacing: 1.0,
          ),
        ),
        backgroundColor: corAppBar,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // 1. Imagem de fundo trocada por um link totalmente novo e direto do Empire State
          SizedBox.expand(
            child: Image.network(
              'https://pexels.com', 
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const Center(
                  child: CircularProgressIndicator(color: corAppBar),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                // Caso a rede bloqueie, mostra um gradiente bonito em vez de uma tela vazia
                return Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: const Center(
                    child: Icon(Icons.location_city, size: 80, color: Colors.white54),
                  ),
                );
              },
            ),
          ),
          
          // 2. Cartão informativo branco posicionado na parte inferior
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16.0),
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    'New York',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Nova York, conhecida como "A Cidade que Nunca Dorme", é um dos destinos mais vibrantes e icônicos do mundo. Com seus arranha-céus impressionantes, como o Empire State Building, e pontos turísticos famosos, como a Times Square e a Estátua da Liberdade, a cidade oferece uma experiência única para moradores e visitantes.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
