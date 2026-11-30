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
          ], // Corrigido: fechamento do ListView movido para o local correto (depois dos ListTiles)
        ),
      ),
      body: Stack(
        children: [
          Container(
            color: Colors.red,
            width: 300,
            height: 300,
          ),
          Container(
            color: Colors.green,
            width: 290,
            height: 290,
          ),
          Container(
            color: Colors.yellow,
            width: 280,
            height: 280,
          ),
        ],
      ),
    );
  }
}
