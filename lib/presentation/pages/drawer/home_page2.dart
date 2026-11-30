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
            const UserAccountsDrawerHeader( // Corrigido: adicionado o 's' em UserAccounts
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
          ], // Corrigido: fechamento do ListView movido para depois dos ListTiles
        ),
      ),
      body: const Center(
        child: Text(
          'Meu Aplicativo',
          style: TextStyle(
            fontSize: 24, 
            fontWeight: FontWeight.bold, // Corrigido: 'FontWeight' com o F maiúsculo
          ),
        ),
      ),
    );
  }
}
