import 'package:flutter/material.dart';

import '../utilidades/cores.dart';

// Faixa azul no topo das telas, com o título e textos de apoio.
class Cabecalho extends StatelessWidget {
  final String titulo;

  // Textos opcionais acima e abaixo do título. "?" quer dizer que podem faltar.
  final String? textoAcima;
  final String? textoAbaixo;

  // Mostra a seta de voltar, nas telas abertas por cima de outra.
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
      // "SafeArea" evita que o texto fique embaixo da barra do celular.
      child: SafeArea(
        bottom: false,
        child: Center(
          // A largura acompanha o conteúdo da tela, que vai até 700.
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
                  // "Expanded" deixa o texto ocupar o espaço que sobra.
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
                  // O "?" na frente só coloca a ação se ela existir.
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
