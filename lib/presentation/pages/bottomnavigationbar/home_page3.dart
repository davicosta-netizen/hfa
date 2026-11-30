import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Variável para guardar o índice do item selecionado na BottomNavigationBar
  int _currentIndex = 0;

  // Lista de textos/telas para exibir no centro do body conforme o item clicado
  final List<Widget> _telas = [
    const Text('Tela Inicial', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
    const Text('Tela de Favoritos', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red)),
    const Text('Tela de Chat', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green)),
    const Text('Tela de Perfil', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.orange)),
  ];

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
      
      // O corpo agora muda dinamicamente com base no item selecionado da barra inferior
      body: Center(
        child: _telas[_currentIndex],
      ),

      // IMPLEMENTAÇÃO DO EXEMPLO 3: BottomNavigationBar Interativo com 4 opções
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        
        // O tipo 'shifting' permite que cada item altere a cor de fundo da barra inteira ao ser ativo
        type: BottomNavigationBarType.shifting, 
        
        selectedItemColor: Colors.white, // Cor do item ativo
        unselectedItemColor: Colors.white60, // Cor dos itens inativos
        
        // Gerenciador de clique e atualização de estado com setState
        onTap: (int index) {
          setState(() {
            _currentIndex = index; // Modifica o índice e reconstrói a interface com a nova cor
          });
        },
        
        // Definição das 4 opções solicitadas com cores de fundo dinâmicas
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Início',
            backgroundColor: Colors.blue, // Fundo azul para o Início
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorito',
            backgroundColor: Colors.red, // Fundo vermelho para Favoritos
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chat',
            backgroundColor: Colors.green, // Fundo verde para Chat
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
            backgroundColor: Colors.orange, // Fundo laranja para Perfil
          ),
        ],
      ),
    );
  }
}
