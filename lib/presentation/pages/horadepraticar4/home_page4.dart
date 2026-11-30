import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Tom de azul padrão utilizado na interface
    const Color themeColor = Color(0xFF4A90E2);

    return Scaffold(
      backgroundColor: Colors.white,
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
      // Centraliza o texto "Olá" na tela
      body: const Center(
        child: Text(
          'Olá',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: themeColor,
          ),
        ),
      ),
      // Botão Flutuante Circular com o ícone de "+"
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: themeColor,
        foregroundColor: Colors.white,
        shape: const CircleBorder(), // Garante o formato circular perfeito
        child: const Icon(Icons.add, size: 28),
      ),
      // Posiciona o FloatingActionButton no centro do recorte da BottomAppBar
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      // Barra de navegação inferior com o recorte (Notch)
      bottomNavigationBar: BottomAppBar(
        color: themeColor,
        // Cria a cavidade arredondada para encaixar o botão flutuante
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0, // Espaçamento entre o botão e a barra
        child: SizedBox(
          height: 60.0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: const Icon(Icons.home, color: Colors.white),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.list_alt, color: Colors.white),
                onPressed: () {},
              ),
              // Espaço invisível no meio para o botão flutuante não sobrepor os ícones
              const SizedBox(width: 40), 
              IconButton(
                icon: const Icon(Icons.person, color: Colors.white),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.settings, color: Colors.white),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
