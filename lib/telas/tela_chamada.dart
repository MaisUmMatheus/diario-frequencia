import 'package:flutter/material.dart';

import '../componentes/cabecalho.dart';
import '../componentes/linha_aluno.dart';
import '../componentes/resumo_totais.dart';
import '../modelos/chamada.dart';
import '../modelos/turma.dart';
import '../servicos/chamada_servico.dart';
import '../utilidades/cores.dart';
import '../utilidades/formatar_data.dart';

// Tela onde o professor informa a situação de cada aluno da turma.
class TelaChamada extends StatefulWidget {
  final Turma turma;

  // Data em que a tela abre. Se não for informada, usa a data de hoje.
  final DateTime? dataInicial;

  const TelaChamada({super.key, required this.turma, this.dataInicial});

  @override
  State<TelaChamada> createState() => _TelaChamadaState();
}

class _TelaChamadaState extends State<TelaChamada> {
  final _servico = ChamadaServico();

  // Vinda da lista de turmas, a data inicial é a atual do dispositivo (R08).
  // Vinda do histórico, é a data da chamada escolhida.
  // "late" permite usar "widget" aqui, porque o valor só é criado no uso.
  late DateTime _data = widget.dataInicial ?? DateTime.now();

  // Fica "null" enquanto a chamada está sendo aberta.
  Chamada? _chamada;
  bool _deuErroAoAbrir = false;

  @override
  void initState() {
    super.initState();
    _abrirChamada();
  }

  // Abre a chamada da turma na data atual da tela: a salva ou uma nova (R07).
  Future<void> _abrirChamada() async {
    try {
      // "widget.turma" é a turma recebida da tela anterior.
      final chamada = await _servico.abrir(widget.turma, _data);
      if (!mounted) return;
      setState(() => _chamada = chamada);
    } catch (erro) {
      if (!mounted) return;
      setState(() => _deuErroAoAbrir = true);
    }
  }

  // Abre o calendário e troca a chamada para a data escolhida.
  Future<void> _escolherData() async {
    final novaData = await showDatePicker(
      context: context,
      initialDate: _data,
      firstDate: DateTime(2000),
      // O último dia disponível é hoje, então o futuro fica bloqueado (R09).
      lastDate: DateTime.now(),
      // Mensagem para quem digita uma data que não é permitida.
      errorInvalidText: 'Escolha uma data entre 2000 e hoje.',
    );

    // "null" significa que o professor cancelou: nada muda.
    if (novaData == null || novaData == _chamada?.data) return;
    if (!mounted) return;

    // Outra data é outra chamada, porque ela é formada por turma + data (R06).
    setState(() {
      _data = novaData;
      _chamada = null;
      _deuErroAoAbrir = false;
    });
    await _abrirChamada();
  }

  // Verifica as regras, salva e avisa o resultado.
  Future<void> _salvar(Chamada chamada) async {
    // Com pendências, só mostra a mensagem. O preenchimento continua (R12).
    final problema = chamada.verificarPendencias();
    if (problema != null) {
      _mostrarMensagem(problema, ehErro: true);
      return;
    }

    try {
      await _servico.salvar(chamada);
      if (!mounted) return;
      // Só chega aqui se o salvamento deu certo (R16).
      _mostrarMensagem('Chamada salva com sucesso.', ehErro: false);
    } catch (erro) {
      if (!mounted) return;
      // Se o armazenamento falhar, avisa sem mostrar sucesso (R17).
      _mostrarMensagem(
        'Não foi possível salvar a chamada. Tente novamente.',
        ehErro: true,
      );
    }
  }

  // Mostra um aviso na parte de baixo da tela.
  void _mostrarMensagem(String texto, {required bool ehErro}) {
    final avisos = ScaffoldMessenger.of(context);
    // Tira o aviso anterior, para o novo aparecer na hora.
    avisos.removeCurrentSnackBar();
    avisos.showSnackBar(
      SnackBar(
        content: Text(texto),
        backgroundColor: ehErro ? Colors.red.shade800 : Colors.green.shade800,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final chamada = _chamada;

    return Scaffold(
      // O botão fica na barra de baixo para os avisos aparecerem acima dele.
      bottomNavigationBar: chamada == null ? null : _montarBotaoSalvar(chamada),
      body: Column(
        children: [
          Cabecalho(
            titulo: widget.turma.nome,
            textoAbaixo: widget.turma.turno,
            mostrarVoltar: true,
            acao: _montarBotaoData(),
          ),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
                child: Column(
                  children: [
                    // Os totais ficam fixos no topo, para não sumirem.
                    if (chamada != null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                        child: ResumoTotais(chamada: chamada),
                      ),
                    // A lista ocupa o resto da altura e rola sozinha.
                    Expanded(child: _montarLista(chamada)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Botão branco do cabeçalho, que mostra a data e abre o calendário.
  Widget _montarBotaoData() {
    return FilledButton.icon(
      onPressed: _escolherData,
      style: FilledButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Cores.azul,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon: const Icon(Icons.calendar_month),
      // O leitor de tela fala "Data da chamada" antes da data.
      label: Text(
        formatarData(_data),
        semanticsLabel: 'Data da chamada: ${formatarData(_data)}',
      ),
    );
  }

  // Rodapé com o aviso de pendentes e o botão de salvar.
  Widget _montarBotaoSalvar(Chamada chamada) {
    final pendentes = chamada.totalNaoInformados;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE1E3EC))),
      ),
      child: SafeArea(
        top: false,
        child: Center(
          // Faz a barra ter só a altura do conteúdo, e não a tela toda.
          heightFactor: 1,
          child: Container(
            constraints: const BoxConstraints(maxWidth: 700),
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Avisa antes do clique quantos alunos ainda faltam.
                if (pendentes > 0)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      pendentes == 1
                          ? 'Falta informar 1 aluno'
                          : 'Falta informar $pendentes alunos',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Cores.textoClaro),
                    ),
                  ),
                // O botão fica sempre ativo. Com pendências, o clique mostra
                // a mensagem do que falta, como pede a regra R12.
                FilledButton.icon(
                  onPressed: () => _salvar(chamada),
                  style: FilledButton.styleFrom(
                    backgroundColor: Cores.azul,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.check),
                  label: const Text('Salvar chamada'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Escolhe o que mostrar: erro, espera ou a lista de alunos.
  Widget _montarLista(Chamada? chamada) {
    if (_deuErroAoAbrir) {
      return const Center(
        child: Text('Não foi possível abrir a chamada desta data.'),
      );
    }

    if (chamada == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      children: [
        for (final registro in chamada.registros)
          LinhaAluno(
            // A chave identifica a linha pela chamada e pelo aluno.
            // Se a data mudar, a linha é refeita do zero e não aproveita
            // o texto digitado em outro dia.
            key: ValueKey('${chamada.id}-${registro.aluno.id}'),
            registro: registro,
            // Usa setState porque muda os botões e os totais.
            aoMudarSituacao: (situacao) {
              setState(() => registro.mudarSituacao(situacao));
            },
            // Não usa setState: o campo já mostra o texto.
            aoMudarJustificativa: (texto) {
              registro.justificativa = texto;
            },
          ),
      ],
    );
  }
}
