import 'package:flutter/material.dart';

// Um botão de situação, como "Presente". Quando está escolhido, fica
// preenchido com a cor da situação. Quando não está, fica só com a borda.
class BotaoSituacao extends StatelessWidget {
  final String texto;
  final Color cor;
  final bool escolhido;
  final VoidCallback aoTocar;

  const BotaoSituacao({
    super.key,
    required this.texto,
    required this.cor,
    required this.escolhido,
    required this.aoTocar,
  });

  @override
  Widget build(BuildContext context) {
    // Os dois estados têm o mesmo tamanho, para a lista não se mexer.
    final formato = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );
    const espaco = EdgeInsets.symmetric(horizontal: 4, vertical: 12);
    final rotulo = Text(
      texto,
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 14, height: 1.2),
    );

    // "Semantics" avisa o leitor de tela qual opção está escolhida.
    return Semantics(
      selected: escolhido,
      child: escolhido
          ? FilledButton(
              onPressed: aoTocar,
              style: FilledButton.styleFrom(
                backgroundColor: cor,
                foregroundColor: Colors.white,
                padding: espaco,
                shape: formato,
                side: BorderSide(color: cor),
              ),
              child: rotulo,
            )
          : OutlinedButton(
              onPressed: aoTocar,
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF3A3D4A),
                padding: espaco,
                shape: formato,
                side: const BorderSide(color: Color(0xFFC9CCD8)),
              ),
              child: rotulo,
            ),
    );
  }
}
