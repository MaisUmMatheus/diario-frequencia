// Testes unitários das regras da chamada.
// Para rodar: flutter test
import 'dart:convert';

import 'package:diario_frequencia/modelos/aluno.dart';
import 'package:diario_frequencia/modelos/chamada.dart';
import 'package:diario_frequencia/modelos/situacao.dart';
import 'package:diario_frequencia/modelos/turma.dart';
import 'package:flutter_test/flutter_test.dart';

// Cria uma turma pequena, só para os testes.
// Os alunos estão fora de ordem de propósito.
// Não usa o dados.json, para não depender dos dados fictícios.
Turma criarTurma() {
  return const Turma(
    id: 'T01',
    nome: '1º ano A',
    turno: 'Manhã',
    alunos: [
      Aluno(id: 'A01', nome: 'Carla', turmaId: 'T01'),
      Aluno(id: 'A02', nome: 'Ana', turmaId: 'T01'),
      Aluno(id: 'A03', nome: 'Bruno', turmaId: 'T01'),
    ],
  );
}

// Uma data que já passou, para os testes que salvam a chamada.
final ontem = DateTime(2026, 12, 10);

void main() {
  group('Chamada nova', () {
    test('descarta a hora e guarda só o dia (R10)', () {
      final chamada = Chamada.nova(
        turma: criarTurma(),
        data: DateTime(2026, 12, 10, 15, 30),
      );

      expect(chamada.data, DateTime(2026, 12, 10));
    });

    test('mesma turma e mesmo dia geram o mesmo identificador (R06)', () {
      final manha = Chamada.nova(
        turma: criarTurma(),
        data: DateTime(2026, 12, 10, 8, 0),
      );
      final noite = Chamada.nova(
        turma: criarTurma(),
        data: DateTime(2026, 12, 10, 19, 45),
      );

      // Mesmo id: salvar a segunda atualiza a primeira, em vez de criar outra.
      expect(manha.id, 'T01_2026-12-10');
      expect(noite.id, manha.id);
    });
  });

  group('Salvar', () {
    test('justificativa só com espaços não permite salvar (R13)', () {
      final chamada = Chamada.nova(turma: criarTurma(), data: ontem);

      chamada.registros[0].mudarSituacao(Situacao.presente); // Ana
      chamada.registros[1].mudarSituacao(Situacao.presente); // Bruno
      chamada.registros[2].mudarSituacao(Situacao.faltaJustificada); // Carla
      chamada.registros[2].justificativa = '   ';

      expect(
        chamada.verificarPendencias(),
        'Escreva a justificativa de Carla.',
      );
    });

    test('data de amanhã é bloqueada (R09)', () {
      final amanha = DateTime.now().add(const Duration(days: 1));
      final chamada = Chamada.nova(turma: criarTurma(), data: amanha);

      expect(chamada.dataEhFutura, isTrue);
      expect(
        chamada.verificarPendencias(),
        'Não é possível fazer chamada em uma data futura.',
      );
    });
  });

  group('Justificativa', () {
    test('é gravada só para falta justificada (R14 e R26)', () {
      final chamada = Chamada.nova(turma: criarTurma(), data: ontem);
      final ana = chamada.registros[0];
      final bruno = chamada.registros[1];
      final carla = chamada.registros[2];

      // Texto forçado em Presente e Falta, que não deve ser salvo.
      ana.mudarSituacao(Situacao.presente);
      ana.justificativa = 'texto que não deve ser salvo';
      bruno.mudarSituacao(Situacao.falta);
      bruno.justificativa = 'texto que não deve ser salvo';

      carla.mudarSituacao(Situacao.faltaJustificada);
      carla.justificativa = '  Atestado médico  ';

      expect(ana.toJson().containsKey('justificativa'), isFalse);
      expect(bruno.toJson().containsKey('justificativa'), isFalse);

      expect(carla.toJson()['justificativa'], 'Atestado médico');
    });
  });

  group('Totais e reabrir', () {
    test('salvar e reabrir devolve a mesma chamada (R07 e R26)', () {
      final original = Chamada.nova(turma: criarTurma(), data: ontem);
      original.registros[0].mudarSituacao(Situacao.presente); // Ana
      original.registros[1].mudarSituacao(Situacao.falta); // Bruno
      original.registros[2].mudarSituacao(Situacao.faltaJustificada); // Carla
      original.registros[2].justificativa = 'Consulta médica';

      // Mesmo caminho do app: vira texto ao salvar e volta ao reabrir.
      final texto = jsonEncode(original.toJson());
      final reaberta = Chamada.fromJson(jsonDecode(texto), criarTurma());

      expect(reaberta.id, original.id);
      expect(reaberta.registros[0].situacao, Situacao.presente);
      expect(reaberta.registros[1].situacao, Situacao.falta);
      expect(reaberta.registros[2].situacao, Situacao.faltaJustificada);
      expect(reaberta.registros[2].justificativa, 'Consulta médica');
    });
  });
}
