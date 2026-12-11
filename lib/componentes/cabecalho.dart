import 'package:flutter/material.dart';

import '../utilidades/cores.dart';

// Faixa azul no topo das telas, com o título e textos de apoio.
class Cabecalho extends StatelessWidget {
  final String titulo;

  final String? textoAcima;
  final String? textoAbaixo;

  final bool mostrarVoltar;

  // Peça opcional no canto direito, como o botão da data.
  final Widget? acao;

  const Cabecalho({
    super.key,
    required this.titulo,
    this.textoAcima,
    this.textoAbaixo,
    this.mostrarVoltar = false,
    this.acao,
  });

  @override
  Widget build(BuildContext context) {
    final textoDeApoio = TextStyle(
      color: Colors.white.withValues(alpha: 0.9),
      fontSize: 15,
    );

    return Container(
      color: Cores.azul,
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 16, 16, 20),
              child: Row(
                children: [
                  if (mostrarVoltar)
                    const BackButton(color: Colors.white)
                  else
                    const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (textoAcima != null)
                          Text(textoAcima!, style: textoDeApoio),
                        Text(
                          titulo,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (textoAbaixo != null)
                          Text(textoAbaixo!, style: textoDeApoio),
                      ],
                    ),
                  ),
                  // Só inclui a ação se ela existir.
                  ?acao,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
