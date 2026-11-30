import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      // Barra superior azul com o menu hambúrguer
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'MEU APP',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      
      // Menu lateral (Hambúrguer)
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
                style: TextStyle(color: Colors.white, fontSize: 20),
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
      
      // Botão azul com ícone de "+" centralizado na tela
      body: Center(
        child: FilledButton.icon(
          onPressed: () {
            // Ação ao clicar no botão
          },
          style: FilledButton.styleFrom(
            backgroundColor: Colors.blue, // Fundo azul igual ao AppBar
          ),
          icon: const Icon(
            Icons.add,
            color: Colors.white, // Ícone branco
          ),
          label: const Text(
            'Adicionar',
            style: TextStyle(
              color: Colors.white, // Texto branco
              fontWeight: FontWeight.bold, // Texto em negrito
            ),
          ),
        ),
      ),
    );
  }
}
