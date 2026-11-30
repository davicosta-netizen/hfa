import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  // Escolha qual tela quer visualizar mudando o número (1, 2 ou 3)
  final int modeloTela = 3; 

  // Dados para as Telas 1 e 2 (Nomes)
  final List<String> nomes = ['Maria', 'José', 'Paulo'];

  // Dados para a Tela 3 (Produtos e Preços)
  final List<Map<String, String>> produtos = [
    {'nome': 'Arros', 'preco': '21.0', 'letra': 'A'},
    {'nome': 'Macarrão', 'preco': '9.75', 'letra': 'M'},
    {'nome': 'Massa de Tomate', 'preco': '4.3', 'letra': 'M'},
    {'nome': 'Farinha', 'preco': '6.0', 'letra': 'F'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD6E4F0), // Fundo azul claro das imagens
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        title: const Text(
          'MEU APP',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: _construirLista(),
    );
  }

  Widget _construirLista() {
    // TELA 1: Lista simples com ícone de pessoa e nomes
    if (modeloTela == 1) {
      return ListView.builder(
        itemCount: nomes.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.person, color: Colors.grey),
            title: Text(
              nomes[index],
              style: const TextStyle(fontSize: 16, color: Colors.black),
            ),
          );
        },
      );
    }

    // TELA 2: Lista com nomes em negrito e linhas divisórias cheias (Divider)
    if (modeloTela == 2) {
      return ListView.separated(
        itemCount: nomes.length,
        separatorBuilder: (context, index) => const Divider(height: 1, color: Colors.grey),
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.person, color: Colors.grey),
            title: Text(
              nomes[index],
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
            ),
          );
        },
      );
    }

    // TELA 3: Lista de produtos com avatar circular azul e preço na direita
    return ListView.builder(
      itemCount: produtos.length,
      itemBuilder: (context, index) {
        final produto = produtos[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.blue[800],
            child: Text(
              produto['letra']!,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          title: Text(
            produto['nome']!,
            style: const TextStyle(fontSize: 16, color: Colors.black),
          ),
          trailing: Text(
            produto['preco']!,
            style: const TextStyle(fontSize: 16, color: Colors.black),
          ),
        );
      },
    );
  }
}
