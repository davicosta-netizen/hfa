import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  // Lista de dados fictícios baseados na imagem
  final List<Map<String, String>> usuarios = [
    {
      'nome': 'Ana da Silva',
      'curso': 'Técnico em Informática',
    },
    {
      'nome': 'Antônio Moreira',
      'curso': 'Sistemas de Informação',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fundo azul claro degradê/suave igual ao das telas anteriores
      backgroundColor: const Color(0xFFD6E4F0),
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
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: usuarios.length,
        itemBuilder: (context, index) {
          final usuario = usuarios[index];
          
          return Card(
            color: const Color(0xFFE0E0E0), // Cor cinza do cartão
            elevation: 4, // Sombra suave abaixo do card
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Ícone da pessoa à esquerda
                      const Icon(Icons.person, color: Colors.grey, size: 28),
                      const SizedBox(width: 16),
                      // Textos empilhados (Nome e Curso)
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              usuario['nome']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              usuario['curso']!,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  // Alinha o botão totalmente à direita na parte inferior
                  Align(
                    alignment: Alignment.bottomRight,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue, // Cor azul do botão
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4), // Borda levemente quadrada
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                      child: const Text(
                        'Mais Informações',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
