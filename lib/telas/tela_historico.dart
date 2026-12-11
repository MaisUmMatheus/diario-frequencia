import 'package:flutter/material.dart';

import '../componentes/cabecalho.dart';
import '../componentes/cartao_chamada.dart';
import '../modelos/chamada.dart';
import '../modelos/turma.dart';
import '../servicos/chamada_servico.dart';
import '../utilidades/cores.dart';
import '../utilidades/formatar_data.dart';
import 'tela_chamada.dart';

// Tela que lista as chamadas salvas e permite abrir para editar.
class TelaHistorico extends StatefulWidget {
  // As turmas são necessárias para montar cada chamada salva.
  final List<Turma> turmas;

  const TelaHistorico({super.key, required this.turmas});

  @override
  State<TelaHistorico> createState() => _TelaHistoricoState();
}

class _TelaHistoricoState extends State<TelaHistorico> {
  // Fica "null" enquanto o histórico está sendo carregado.
  List<Chamada>? _chamadas;
  bool _deuErro = false;

  @override
  void initState() {
    super.initState();
    _carregarChamadas();
  }

  Future<void> _carregarChamadas() async {
    try {
      final chamadas = await ChamadaServico().listar(widget.turmas);
      if (!mounted) return;
      setState(() => _chamadas = chamadas);
    } catch (erro) {
      if (!mounted) return;
      setState(() => _deuErro = true);
    }
  }

  // Abre a mesma tela de Chamada, na turma e na data escolhidas.
  Future<void> _abrirChamada(Chamada chamada) async {
    // O "await" espera o professor voltar da tela de Chamada.
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            TelaChamada(turma: chamada.turma, dataInicial: chamada.data),
      ),
    );

    // Carrega de novo, porque a chamada pode ter sido editada.
    await _carregarChamadas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Cabecalho(
            titulo: 'Histórico',
            textoAbaixo: 'Chamadas salvas',
            mostrarVoltar: true,
          ),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
                child: _montarConteudo(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Escolhe o que mostrar: erro, espera, histórico vazio ou a lista.
  Widget _montarConteudo() {
    final chamadas = _chamadas;

    if (_deuErro) {
      return const Text('Não foi possível carregar o histórico.');
    }

    if (chamadas == null) {
      return const CircularProgressIndicator();
    }

    if (chamadas.isEmpty) {
      return const Text('Nenhuma chamada salva ainda.');
    }

    // Monta a lista com a data acima de cada grupo de chamadas.
    // Como a lista já vem ordenada por data, basta mostrar a data
    // sempre que ela for diferente da chamada anterior.
    final itens = <Widget>[];
    DateTime? dataAnterior;

    for (final chamada in chamadas) {
      if (chamada.data != dataAnterior) {
        itens.add(_montarData(chamada.data));
        dataAnterior = chamada.data;
      }
      itens.add(
        CartaoChamada(chamada: chamada, aoTocar: () => _abrirChamada(chamada)),
      );
    }

    return ListView(padding: const EdgeInsets.all(16), children: itens);
  }

  // Título de um grupo, como "11/12/2026".
  Widget _montarData(DateTime data) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 8, left: 4),
      child: Text(
        formatarData(data),
        style: const TextStyle(fontSize: 16, color: Cores.textoClaro),
      ),
    );
  }
}
