import 'package:flutter/material.dart';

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
            const UserAccountsDrawerHeader( // Corrigido: era UserAccountDrawerHeader (com 's')
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              accountName: Text('Paola G D'),
              accountEmail: Text('paola@gmail.com'),
              currentAccountPicture: CircleAvatar(
                child: Text(
                  'P.G.',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Minha Conta'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text('Meus Pedidos'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('Favoritos'),
              onTap: () {},
            ),
          ], // Corrigido: Fechamento do ListView estava duplicado e no local errado
        ),
      ),
      body: Container(
        color: Colors.red,
        margin: const EdgeInsets.all(20),
        child: const Center( // Corrigido: Removido um hífen (-) que estava antes do child
          child: Text(
            'Meu Aplicativo',
            style: TextStyle(
              color: Colors.white, 
              fontSize: 24,
              fontWeight: FontWeight.bold, // Corrigido: 'fontweight' precisa do W maiúsculo
            ),
          ),
        ),
      ),
    );
  }
}
