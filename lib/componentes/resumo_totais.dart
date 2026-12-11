import 'package:flutter/material.dart';

import '../modelos/chamada.dart';

// Mostra os totais de presentes, ausentes e não informados.
class ResumoTotais extends StatelessWidget {
  final Chamada chamada;

  const ResumoTotais({super.key, required this.chamada});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _montarTotal(context, 'Presentes', chamada.totalPresentes),
        _montarTotal(context, 'Ausentes', chamada.totalAusentes),
        _montarTotal(context, 'Não informados', chamada.totalNaoInformados),
      ],
    );
  }

  // Monta um número com o nome dele embaixo.
  Widget _montarTotal(BuildContext context, String nome, int total) {
    // "Expanded" divide a largura da tela igualmente entre os três.
    return Expanded(
      child: Column(
        children: [
          Text('$total', style: Theme.of(context).textTheme.headlineSmall),
          Text(nome, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
