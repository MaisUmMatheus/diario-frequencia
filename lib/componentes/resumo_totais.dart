import 'package:flutter/material.dart';

import '../modelos/chamada.dart';
import '../utilidades/cores.dart';

// Totais de presentes, ausentes e não informados (R15).
// Os números vêm prontos do modelo da chamada.
class ResumoTotais extends StatelessWidget {
  final Chamada chamada;

  const ResumoTotais({super.key, required this.chamada});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _montarTotal(
          'Presentes',
          chamada.totalPresentes,
          Cores.fundoPresente,
          Cores.presente,
        ),
        const SizedBox(width: 8),
        _montarTotal(
          'Ausentes',
          chamada.totalAusentes,
          Cores.fundoAusente,
          Cores.falta,
        ),
        const SizedBox(width: 8),
        _montarTotal(
          'Não informados',
          chamada.totalNaoInformados,
          Cores.fundoNaoInformado,
          const Color(0xFF3A3D4A),
        ),
      ],
    );
  }

  Widget _montarTotal(String nome, int total, Color fundo, Color texto) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          color: fundo,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              '$total',
              style: TextStyle(
                color: texto,
                fontSize: 26,
                fontWeight: FontWeight.w600,
              ),
            ),
            // Em telas estreitas, diminui o texto para caber sem cortar (R20).
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(nome, style: TextStyle(color: texto, fontSize: 14)),
            ),
          ],
        ),
      ),
    );
  }
}
