import 'package:flutter/material.dart'; // Corrigido: removido o espaço após 'package:'

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'MEU APP',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'Home',
                style: TextStyle(color: Colors.white, fontSize: 20), // Opcional: para o texto ficar visível no fundo azul
              ),
            ),
            ListTile(
              title: const Text('Minha Conta'),
              onTap: () {},
            ),
            ListTile(
              title: const Text('Meus Pedidos'),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text(
          'Meu Aplicativo',
          style: TextStyle(
            fontSize: 24, 
            fontWeight: FontWeight.bold, // Corrigido: 'fontWeight' e 'FontWeight' com as primeiras letras maiúsculas
          ),
        ),
      ),
    );
  }
}
