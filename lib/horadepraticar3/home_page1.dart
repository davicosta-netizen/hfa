import 'package:exemplo1/core/utils/url_utils.dart';
import 'package:flutter/material.dart';

// Mantendo o nome HomePage que você pediu
class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.blue, // Fundo azul sólido do print
              ),
              accountName: const Text(
                'Paola Guimarães Dias',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              accountEmail: const Text('paola@gmail.com'),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text(
                  'P.G.D',
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.assignment), // Ícone estilo documento/lista do print
              title: const Text('Curso de Flutter'),
              onTap: () {
                openUrl('https://youtube.com');
              },
            ),
            ListTile(
              leading: const Icon(Icons.assignment),
              title: const Text('Curso de PHP'),
              onTap: () {
                // Abre o link do YouTube do print
                openUrl('https://youtu.be/TfsO0BGvGn0?si=5S_b4LXgirFuBA3u');
              },
            ),
            ListTile(
              leading: const Icon(Icons.assignment),
              title: const Text('Curso de JAVA'),
              onTap: () {
                openUrl('https://youtube.com');
              },
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text(
          'Abra o menu lateral para ver os cursos!',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ),
    );
  }
}
