import 'dart:convert';

import 'package:flutter/services.dart';

import '../modelos/aluno.dart';
import '../modelos/turma.dart';

// O aplicativo tem um único professor, já identificado e sem login.
// O nome é fictício.
const nomeDoProfessor = 'Prof. Marcos Andrade';

// Lê os dados fictícios que vão junto com o aplicativo.
class DadosServico {
  // "Future" indica que a resposta não vem na hora: é preciso esperar.
  Future<List<Turma>> carregarTurmas() async {
    // Lê o arquivo inteiro como texto. "await" espera a leitura terminar.
    final texto = await rootBundle.loadString('assets/dados.json');

    // Transforma o texto em um mapa, com as listas "turmas" e "alunos".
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
