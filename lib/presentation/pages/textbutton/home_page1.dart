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
      
      // Botão tonalizado centralizado na tela
      body: Center(
        child: FilledButton.tonal(
          onPressed: () {
            // Ação ao clicar no botão
          },
          child: const Text(
            'Clique aqui',
            style: TextStyle(
              fontSize: 24, // Ajustado para o tamanho solicitado
              fontWeight: FontWeight.bold, // Texto em negrito
            ),
          ),
        ),
      ),
    );
  }
}
