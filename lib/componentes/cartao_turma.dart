import 'package:flutter/material.dart';

import '../modelos/turma.dart';

// Cartão que mostra o nome, o turno e a quantidade de alunos de uma turma.
class CartaoTurma extends StatelessWidget {
  final Turma turma;

  // Função recebida da tela, chamada quando o professor toca no cartão.
  final VoidCallback aoTocar;

  const CartaoTurma({super.key, required this.turma, required this.aoTocar});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.groups),
        title: Text(turma.nome),
        subtitle: Text(
          'Turno: ${turma.turno}\n${turma.quantidadeDeAlunos} alunos',
        ),
        // A seta mostra que o cartão pode ser tocado.
        trailing: const Icon(Icons.chevron_right),
        onTap: aoTocar,
      ),
    );
  }
}
