import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Definindo a cor azul tema utilizada no AppBar e nos botões
    const Color themeColor = Color(0xFF4A90E2);

    // Função auxiliar para criar cada botão (Column com 2 filhos: Icon e Text)
    Widget buildButtonColumn(IconData icon, String label) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: themeColor),
          const SizedBox(height: 8), // Espaço entre o ícone e o texto
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: themeColor,
            ),
          ),
        ],
      );
    }

    // Button Section: Row com 3 filhos espalhados igualmente
    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        buildButtonColumn(Icons.call, 'Ligar'),
        buildButtonColumn(Icons.near_me, 'Rota'),
        buildButtonColumn(Icons.share, 'Compartilhar'),
      ],
    );

    return Scaffold(
      // Cor de fundo azul bem claro acinzentado conforme o print
      backgroundColor: const Color(0xFFDEE7F2), 
      appBar: AppBar(
        backgroundColor: themeColor,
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
          // Ocupa todo o espaço restante e centraliza o texto principal
          const Expanded(
            child: Center(
              child: Text(
                'Conteúdo Principal',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
          // Adiciona a seção de botões na parte inferior com um espaçamento (padding)
          Padding(
            padding: const EdgeInsets.only(bottom: 24.0, top: 16.0),
            child: buttonSection,
          ),
        ],
      ),
    );
  }
}
