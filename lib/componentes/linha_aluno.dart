import 'package:flutter/material.dart';

import '../modelos/registro_aluno.dart';
import '../modelos/situacao.dart';

// Mostra um aluno e permite informar a situação e a justificativa.
// Esta peça não altera os dados: ela só avisa a tela do que foi feito.
class LinhaAluno extends StatelessWidget {
  final RegistroAluno registro;

  // Funções recebidas da tela, chamadas quando o professor muda algo.
  final void Function(Situacao) aoMudarSituacao;
  final void Function(String) aoMudarJustificativa;

  const LinhaAluno({
    super.key,
    required this.registro,
    required this.aoMudarSituacao,
    required this.aoMudarJustificativa,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              registro.aluno.nome,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text('Situação: ${registro.situacao.texto}'),
            const SizedBox(height: 8),
            // "Wrap" passa os botões para a linha de baixo se faltar espaço.
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _montarOpcao(Situacao.presente),
                _montarOpcao(Situacao.falta),
                _montarOpcao(Situacao.faltaJustificada),
              ],
            ),
            // O campo só aparece quando a falta é justificada.
            if (registro.situacao == Situacao.faltaJustificada)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: TextFormField(
                  initialValue: registro.justificativa,
                  onChanged: aoMudarJustificativa,
                  decoration: const InputDecoration(
                    labelText: 'Justificativa (obrigatória)',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Monta um botão de situação. Fica marcado se for a situação atual.
  Widget _montarOpcao(Situacao situacao) {
    return ChoiceChip(
      label: Text(situacao.texto),
      selected: registro.situacao == situacao,
      // Sem o sinal de "visto", o botão não muda de tamanho ao ser marcado.
      // Assim a lista não se desloca e o professor não toca no aluno errado.
      showCheckmark: false,
      onSelected: (_) => aoMudarSituacao(situacao),
    );
  }
}
