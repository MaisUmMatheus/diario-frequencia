import 'package:flutter/material.dart';

import '../modelos/registro_aluno.dart';
import '../modelos/situacao.dart';
import '../utilidades/cores.dart';
import 'botao_situacao.dart';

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
    final pendente = registro.situacao == Situacao.naoInformado;

    return Card(
      // O aluno ainda sem situação ganha uma borda azul, para chamar atenção.
      shape: pendente
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Cores.azul, width: 1.5),
            )
          : null,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // "Wrap" passa a etiqueta para baixo do nome se faltar espaço.
            Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  registro.aluno.nome,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (pendente) _montarEtiquetaPendente(),
              ],
            ),
            const SizedBox(height: 12),
            // "IntrinsicHeight" deixa os três botões com a mesma altura,
            // mesmo quando o texto de um deles ocupa duas linhas.
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _montarOpcao(Situacao.presente, Cores.presente),
                  const SizedBox(width: 8),
                  _montarOpcao(Situacao.falta, Cores.falta),
                  const SizedBox(width: 8),
                  _montarOpcao(
                    Situacao.faltaJustificada,
                    Cores.faltaJustificada,
                  ),
                ],
              ),
            ),
            // O campo só aparece quando a falta é justificada.
            if (registro.situacao == Situacao.faltaJustificada)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: TextFormField(
                  initialValue: registro.justificativa,
                  onChanged: aoMudarJustificativa,
                  decoration: InputDecoration(
                    labelText: 'Justificativa (obrigatória)',
                    labelStyle: const TextStyle(color: Cores.faltaJustificada),
                    enabledBorder: _bordaJustificativa(1),
                    focusedBorder: _bordaJustificativa(2),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Monta um botão de situação. Fica preenchido se for a situação atual.
  // "Expanded" divide a largura igualmente entre os três botões.
  Widget _montarOpcao(Situacao situacao, Color cor) {
    return Expanded(
      child: BotaoSituacao(
        texto: situacao.texto,
        cor: cor,
        escolhido: registro.situacao == situacao,
        aoTocar: () => aoMudarSituacao(situacao),
      ),
    );
  }

  // Etiqueta cinza "Não informado", ao lado do nome.
  Widget _montarEtiquetaPendente() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Cores.fundoNaoInformado,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        Situacao.naoInformado.texto,
        style: const TextStyle(fontSize: 13, color: Color(0xFF3A3D4A)),
      ),
    );
  }

  // Borda marrom do campo de justificativa. A largura muda ao digitar.
  OutlineInputBorder _bordaJustificativa(double largura) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Cores.faltaJustificada, width: largura),
    );
  }
}
