import 'package:flutter/material.dart';

import '../componentes/cabecalho.dart';
import '../componentes/cartao_turma.dart';
import '../modelos/turma.dart';
import '../servicos/dados_servico.dart';
import 'tela_chamada.dart';
import 'tela_historico.dart';

// Primeira tela do aplicativo: lista as turmas do professor.
class TelaTurmas extends StatefulWidget {
  const TelaTurmas({super.key});

  @override
  State<TelaTurmas> createState() => _TelaTurmasState();
}

class _TelaTurmasState extends State<TelaTurmas> {
  // Estas três informações decidem o que aparece na tela.
  List<Turma> _turmas = [];
  bool _carregando = true;
  bool _deuErro = false;

  // Roda uma única vez, quando a tela é aberta.
  @override
  void initState() {
    super.initState();
    _carregarTurmas();
  }

  Future<void> _carregarTurmas() async {
    try {
      final turmas = await DadosServico().carregarTurmas();

      // Se a tela foi fechada durante a espera, não há o que atualizar.
      if (!mounted) return;

      // "setState" avisa o Flutter que algo mudou e a tela é redesenhada.
      setState(() {
        _turmas = turmas;
        _carregando = false;
      });
    } catch (erro) {
      if (!mounted) return;
      setState(() {
        _deuErro = true;
        _carregando = false;
      });
    }
  }

  // Abre a tela de Chamada por cima desta, como uma carta sobre a outra.
  void _abrirChamada(Turma turma) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TelaChamada(turma: turma)),
    );
  }

  void _abrirHistorico() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TelaHistorico(turmas: _turmas)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Cabecalho(
            titulo: 'Turmas',
            acao: _turmas.isEmpty
                ? null
                // Só aparece depois que as turmas foram carregadas.
                : TextButton.icon(
                    onPressed: _abrirHistorico,
                    style: TextButton.styleFrom(foregroundColor: Colors.white),
                    icon: const Icon(Icons.history),
                    label: const Text('Histórico'),
                  ),
          ),
          Expanded(
            child: Center(
              // No computador, limita a largura para o conteúdo não esticar.
              // No celular, ocupa a largura disponível.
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

  // Escolhe o que mostrar: espera, erro ou a lista de turmas.
  Widget _montarConteudo() {
    if (_carregando) {
      return const CircularProgressIndicator();
    }

    if (_deuErro) {
      return const Text('Não foi possível carregar as turmas.');
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(nomeDoProfessor),
        const SizedBox(height: 16),
        // Cria um cartão para cada turma da lista.
        for (final turma in _turmas)
          CartaoTurma(turma: turma, aoTocar: () => _abrirChamada(turma)),
      ],
    );
  }
}
