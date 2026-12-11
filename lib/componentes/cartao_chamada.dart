import 'package:flutter/material.dart';

import '../modelos/chamada.dart';
import '../utilidades/formatar_data.dart';

// Cartão do histórico: mostra a turma, a data e o resumo de uma chamada.
class CartaoChamada extends StatelessWidget {
  final Chamada chamada;

  // Função recebida da tela, chamada quando o professor toca no cartão.
  final VoidCallback aoTocar;

  const CartaoChamada({
    super.key,
    required this.chamada,
    required this.aoTocar,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.event_note),
        title: Text('${chamada.turma.nome} - ${formatarData(chamada.data)}'),
        // Toda chamada salva está completa, então não há "não informados".
        subtitle: Text(
          'Presentes: ${chamada.totalPresentes}\n'
          'Ausentes: ${chamada.totalAusentes}',
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: aoTocar,
      ),
    );
  }
}
