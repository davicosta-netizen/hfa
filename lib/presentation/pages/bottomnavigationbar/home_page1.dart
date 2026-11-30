import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Variável para guardar o índice do item selecionado na BottomNavigationBar
  int _currentIndex = 0;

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
      
      // Menu lateral (Hambúrguer) IDÊNTICO ao da imagem enviada
      drawer: Drawer(
        backgroundColor: const Color(0xFFF9F5F9), // Fundo levemente rosado/claro como na imagem
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Cabeçalho personalizado com foto, nome e e-mail
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.blue,
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Color(0xFFE1D5EC), // Cor de fundo lilás claro do círculo
                child: Text(
                  'P.G.',
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              accountName: const Text(
                'Paola G D',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              accountEmail: const Text(
                'paola@gmail.com',
                style: TextStyle(
                  color: Colors.white70,
                ),
              ),
            ),
            
            // Item: Minha Conta com ícone de pessoa
            ListTile(
              leading: const Icon(Icons.person, color: Colors.black),
              title: const Text(
                'Minha Conta',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              onTap: () {},
            ),
            
            // Item: Meus Pedidos com ícone de carrinho de compras
            ListTile(
              leading: const Icon(Icons.shopping_cart, color: Colors.black),
              title: const Text(
                'Meus Pedidos',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              onTap: () {},
            ),
            
            // Item: Favoritos com ícone de coração
            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.black),
              title: const Text(
                'Favoritos',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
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
            backgroundColor: Colors.blue, 
          ),
          icon: const Icon(
            Icons.add,
            color: Colors.white, 
          ),
          label: const Text(
            'Adicionar',
            style: TextStyle(
              color: Colors.white, 
              fontWeight: FontWeight.bold, 
            ),
          ),
        ),
      ),

      // Implementação da BottomNavigationBar Básica (Exemplo 1)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex, // Define qual item começa ativo (Início - índice 0)
        selectedItemColor: Colors.blue, // Define a cor azul para o item selecionado
        unselectedItemColor: Colors.grey, // Define uma cor neutra para os itens inativos
        onTap: (int index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Início',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Minha Conta',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Configurações',
          ),
        ],
      ),
    );
  }
}
