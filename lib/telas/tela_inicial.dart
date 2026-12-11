import 'package:flutter/material.dart';

import '../modelos/turma.dart';
import '../servicos/dados_servico.dart';
import 'tela_historico.dart';
import 'tela_turmas.dart';

// Primeira tela do aplicativo. Carrega as turmas uma vez e mostra a
// barra de baixo, que troca entre as abas Turmas e Histórico.
class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  // Estas informações decidem o que aparece na tela.
  List<Turma> _turmas = [];
  bool _carregando = true;
  bool _deuErro = false;

  // Aba escolhida na barra de baixo: 0 é Turmas e 1 é Histórico.
  int _abaAtual = 0;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _montarConteudo(),
      // A barra só aparece depois que as turmas foram carregadas.
      bottomNavigationBar: _turmas.isEmpty ? null : _montarBarra(),
    );
  }

  // Escolhe o que mostrar: espera, erro ou a aba escolhida.
  Widget _montarConteudo() {
    if (_carregando) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_deuErro) {
      return const Center(child: Text('Não foi possível carregar as turmas.'));
    }

    // O Histórico é criado de novo a cada visita à aba, então sempre
    // mostra as chamadas salvas mais recentes.
    if (_abaAtual == 1) {
      return TelaHistorico(turmas: _turmas);
    }

    return TelaTurmas(turmas: _turmas);
  }

  // Barra de baixo com as abas. No computador, os botões ficam na mesma
  // largura do conteúdo, em vez de irem para os cantos da tela.
  Widget _montarBarra() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE1E3EC))),
      ),
      child: Center(
        // Faz a barra ter só a altura dos botões, e não a tela toda.
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: NavigationBar(
            selectedIndex: _abaAtual,
            backgroundColor: Colors.white,
            // Ao tocar em uma aba, guarda a escolha e redesenha a tela.
            onDestinationSelected: (aba) => setState(() => _abaAtual = aba),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.groups_outlined),
                selectedIcon: Icon(Icons.groups),
                label: 'Turmas',
              ),
              NavigationDestination(
                icon: Icon(Icons.history),
                label: 'Histórico',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
