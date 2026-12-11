import 'package:flutter/material.dart';

import '../componentes/cabecalho.dart';
import '../componentes/cartao_turma.dart';
import '../modelos/turma.dart';
import '../servicos/dados_servico.dart';
import '../utilidades/formatar_data.dart';
import 'tela_chamada.dart';

// Aba Turmas: lista as turmas do professor.
// As turmas chegam prontas da tela inicial, que já fez o carregamento.
class TelaTurmas extends StatelessWidget {
  final List<Turma> turmas;

  const TelaTurmas({super.key, required this.turmas});

  void _abrirChamada(BuildContext context, Turma turma) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TelaChamada(turma: turma)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Cabecalho(
          textoAcima: 'Olá, $nomeDoProfessor',
          titulo: 'Minhas turmas',
          textoAbaixo: formatarDataComDiaDaSemana(DateTime.now()),
        ),
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  for (final turma in turmas)
                    CartaoTurma(
                      turma: turma,
                      aoTocar: () => _abrirChamada(context, turma),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
