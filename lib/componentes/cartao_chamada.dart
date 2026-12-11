import 'package:flutter/material.dart';

import '../modelos/chamada.dart';
import '../utilidades/cores.dart';

// Cartão do histórico: mostra a turma e o resumo de uma chamada.
// A data aparece acima do grupo de cartões, na tela de Histórico.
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
    // Toda chamada salva está completa, então não há "não informados".
    final presentes = chamada.totalPresentes;
    final ausentes = chamada.totalAusentes;

    return Card(
      // "clipBehavior" faz o efeito do toque respeitar os cantos redondos.
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: aoTocar,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      chamada.turma.nome,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Icon(Icons.edit_outlined, size: 18, color: Cores.azul),
                  const SizedBox(width: 4),
                  const Text('Editar', style: TextStyle(color: Cores.azul)),
                ],
              ),
              const SizedBox(height: 12),
              _montarBarra(presentes, ausentes),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    presentes == 1 ? '1 presente' : '$presentes presentes',
                    style: const TextStyle(color: Cores.textoClaro),
                  ),
                  Text(
                    ausentes == 1 ? '1 ausente' : '$ausentes ausentes',
                    style: const TextStyle(color: Cores.textoClaro),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Barra dividida em verde (presentes) e vermelho (ausentes).
  // "flex" faz cada parte ocupar uma fatia do tamanho do seu total.
  Widget _montarBarra(int presentes, int ausentes) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        height: 10,
        child: Row(
          children: [
            if (presentes > 0)
              Expanded(
                flex: presentes,
                child: Container(color: Cores.presente),
              ),
            if (ausentes > 0)
              Expanded(
                flex: ausentes,
                child: Container(color: Cores.falta),
              ),
          ],
        ),
      ),
    );
  }
}
