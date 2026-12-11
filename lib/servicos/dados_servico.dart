import 'dart:convert';

import 'package:flutter/services.dart';

import '../modelos/aluno.dart';
import '../modelos/turma.dart';

// Professor único, fictício e já identificado, sem login (R01).
const nomeDoProfessor = 'Prof. Marcos Andrade';

// Lê os dados fictícios que vão junto com o aplicativo.
class DadosServico {
  Future<List<Turma>> carregarTurmas() async {
    final texto = await rootBundle.loadString('assets/dados.json');

    final dados = jsonDecode(texto) as Map<String, dynamic>;

    // Cria primeiro os alunos, porque cada turma precisa deles.
    final alunos = <Aluno>[];
    for (final item in dados['alunos'] as List) {
      alunos.add(Aluno.fromJson(item as Map<String, dynamic>));
    }

    final turmas = <Turma>[];
    for (final item in dados['turmas'] as List) {
      turmas.add(Turma.fromJson(item as Map<String, dynamic>, alunos));
    }

    return turmas;
  }
}
