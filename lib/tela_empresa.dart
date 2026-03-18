import 'package:flutter/material.dart';

class TelaEmpresa extends StatelessWidget {
  final String titulo;
  final String descricao;
  final String imagem;

  const TelaEmpresa({
    super.key,
    required this.titulo,
    required this.descricao,
    required this.imagem,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
      ),
      body: Column(
        children: [
          Image.asset(
            imagem,
            width: double.infinity,
            height: 250,
            fit: BoxFit.cover,
          ),

          const SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              descricao,
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),

          const Spacer(),

          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Voltar"),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}