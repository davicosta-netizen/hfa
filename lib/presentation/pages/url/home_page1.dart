import 'package:exemplo1/core/utils/url_utils.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;
  final screens = [
     Center(
      child: Image.network('https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
      width: 300,
      height: 300,
      ),
    ),
     Center(
      child: Image.asset('assets/assets/img/leao.jpg',
      width: 300,
      height: 300,
      ),
    ),
    Container(
      padding: const EdgeInsets.all(30),
      alignment: Alignment.center,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
        ),
        onPressed: () => openUrl('https://flutter.dev/'), 
        child: const Text(
          'Acessar Flutter.dev',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
      ),
    )
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const Text(
            "MEU APP",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          iconTheme: const IconThemeData(
            color: Colors.white,
          )),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                image: DecorationImage(
                image: AssetImage('assets/assets/img/fundo.jpg'
                ),
                fit: BoxFit.cover,
                ),
              ),
              accountName: Text('Meu nome'),
              accountEmail: Text('meunome@gmail.com'),
              currentAccountPicture: CircleAvatar(
              backgroundImage: NetworkImage('https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg'), //NetworkImage

                //backgroundColor: Color.fromARGB(255, 3, 89, 160),
                //child: Text(
                  //'M.N.',
                  //style: TextStyle(
                   // color: Colors.white,
                  ),
                ),
              
            
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Minha conta'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text('Meus pedidos'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('Favoritos'),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        iconSize: 30,
        selectedFontSize: 15,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
        backgroundColor: Colors.blue,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white60,
        showUnselectedLabels: false,
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Imagem da Internet",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Imagem do Dispositivo",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: "Acesso a URL",
          ),
        ],
      ),
    );
  }
}