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
      
      // Menu lateral (Hambúrguer) personalizado da Paola mantido
      drawer: Drawer(
        backgroundColor: const Color(0xFFF9F5F9),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.blue,
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Color(0xFFE1D5EC),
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
            ListTile(
              leading: const Icon(Icons.person, color: Colors.black87),
              title: const Text(
                'Minha Conta',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart, color: Colors.black87),
              title: const Text(
                'Meus Pedidos',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.black87),
              title: const Text(
                'Favoritos',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              onTap: () {},
            ),
          ],
        ),
      ),
      
      // Botão azul com ícone de "+" centralizado na tela mantido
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

      // IMPLEMENTAÇÃO DO EXEMPLO 2: BottomNavigationBar Personalizado
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        
        // 1. Alteração da cor de fundo da barra (Ex: Um azul bem escuro para contrastar)
        backgroundColor: const Color(0xFF1A237E), 
        
        // 2. Alteração do tamanho dos ícones (Aumentado para 32)
        iconSize: 32.0, 
        
        // Definição das cores dos itens
        selectedItemColor: Colors.amber, // Cor do item ativo (destaque)
        unselectedItemColor: Colors.white70, // Cor dos itens inativos
        
        // 3 e 4. Alteração do tamanho da fonte (18) e estilo em negrito para o item selecionado
        selectedLabelStyle: const TextStyle(
          fontSize: 18.0, 
          fontWeight: FontWeight.bold,
        ),
        
        // Mantém o tamanho normal para os não selecionados para dar efeito de zoom
        unselectedLabelStyle: const TextStyle(
          fontSize: 14.0,
        ),
        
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
