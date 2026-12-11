import 'package:flutter/material.dart';

import '../modelos/turma.dart';
import '../utilidades/cores.dart';

// Cartão que mostra o nome, o turno e a quantidade de alunos de uma turma.
class CartaoTurma extends StatelessWidget {
  final Turma turma;

  // Função recebida da tela, chamada quando o professor toca no cartão.
  final VoidCallback aoTocar;

  const CartaoTurma({super.key, required this.turma, required this.aoTocar});

  // Ícone que combina com o turno: sol de manhã, pôr do sol à tarde.
  IconData _iconeDoTurno() {
    switch (turma.turno) {
      case 'Manhã':
        return Icons.wb_sunny_outlined;
      case 'Tarde':
        return Icons.wb_twilight;
      default:
        return Icons.schedule;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      // "clipBehavior" faz o efeito do toque respeitar os cantos redondos.
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: aoTocar,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 12, 18),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      turma.nome,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          _iconeDoTurno(),
                          size: 18,
                          color: Cores.textoClaro,
                        ),
                        const SizedBox(width: 6),
                        // "Flexible" deixa o texto quebrar a linha se faltar
                        // espaço, em vez de passar da borda do cartão.
                        Flexible(
                          child: Text(
                            '${turma.turno} · '
                            '${turma.quantidadeDeAlunos} alunos',
                            style: const TextStyle(
                              fontSize: 15,
                              color: Cores.textoClaro,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // A seta mostra que o cartão pode ser tocado.
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
