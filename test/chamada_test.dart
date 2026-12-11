// Testes unitários das regras da chamada.
// Eles conferem os modelos sozinhos, sem abrir telas nem o navegador.
// Para rodar: flutter test
import 'dart:convert';

import 'package:diario_frequencia/modelos/aluno.dart';
import 'package:diario_frequencia/modelos/chamada.dart';
import 'package:diario_frequencia/modelos/situacao.dart';
import 'package:diario_frequencia/modelos/turma.dart';
import 'package:flutter_test/flutter_test.dart';

// Cria uma turma pequena, só para os testes.
// Os alunos estão fora de ordem de propósito.
// Não usa o dados.json: se os dados fictícios mudarem, os testes continuam valendo.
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
  // "group" junta testes do mesmo assunto, como uma pasta.
  group('Chamada nova', () {
    // "test" é um teste: um nome e o que deve acontecer.
    test('descarta a hora e guarda só o dia (R10)', () {
      // Preparar e agir: cria a chamada às 15h30.
      final chamada = Chamada.nova(
        turma: criarTurma(),
        data: DateTime(2026, 12, 10, 15, 30),
      );

      // Conferir: "expect" compara o resultado com o esperado.
      // A data deve ser o dia 10, à meia-noite.
      expect(chamada.data, DateTime(2026, 12, 10));
    });

    test('mesma turma e mesmo dia geram o mesmo identificador (R06)', () {
      // Duas chamadas da mesma turma, no mesmo dia, em horários diferentes.
      final manha = Chamada.nova(
        turma: criarTurma(),
        data: DateTime(2026, 12, 10, 8, 0),
      );
      final noite = Chamada.nova(
        turma: criarTurma(),
        data: DateTime(2026, 12, 10, 19, 45),
      );

      // As duas têm o mesmo identificador.
      // Por isso, salvar a segunda atualiza a primeira, em vez de criar outra.
      expect(manha.id, 'T01_2026-12-10');
      expect(noite.id, manha.id);
    });
  });

  group('Salvar', () {
    test('justificativa só com espaços não permite salvar (R13)', () {
      final chamada = Chamada.nova(turma: criarTurma(), data: ontem);

      // Ana e Bruno presentes. Carla com falta justificada,
      // mas a justificativa tem só espaços.
      chamada.registros[0].mudarSituacao(Situacao.presente); // Ana
      chamada.registros[1].mudarSituacao(Situacao.presente); // Bruno
      chamada.registros[2].mudarSituacao(Situacao.faltaJustificada); // Carla
      chamada.registros[2].justificativa = '   ';

      // Deve aparecer a mensagem pedindo a justificativa da Carla.
      expect(
        chamada.verificarPendencias(),
        'Escreva a justificativa de Carla.',
      );
    });

    test('data de amanhã é bloqueada (R09)', () {
      // "add" soma um dia à data de hoje.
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

      // Ana presente e Bruno com falta, os dois com um texto escrito à força.
      ana.mudarSituacao(Situacao.presente);
      ana.justificativa = 'texto que não deve ser salvo';
      bruno.mudarSituacao(Situacao.falta);
      bruno.justificativa = 'texto que não deve ser salvo';

      // Carla com falta justificada, com espaços sobrando nas pontas.
      carla.mudarSituacao(Situacao.faltaJustificada);
      carla.justificativa = '  Atestado médico  ';

      // "containsKey" diz se o campo existe no que vai ser salvo.
      expect(ana.toJson().containsKey('justificativa'), isFalse);
      expect(bruno.toJson().containsKey('justificativa'), isFalse);

      // A justificativa da Carla é salva, sem os espaços das pontas.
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

      // Faz o mesmo caminho do aplicativo: transforma em texto para salvar
      // e depois lê o texto de volta, como ao abrir pelo histórico.
      final texto = jsonEncode(original.toJson());
      final reaberta = Chamada.fromJson(jsonDecode(texto), criarTurma());

      // A chamada reaberta é igual à original.
      expect(reaberta.id, original.id);
      expect(reaberta.registros[0].situacao, Situacao.presente);
      expect(reaberta.registros[1].situacao, Situacao.falta);
      expect(reaberta.registros[2].situacao, Situacao.faltaJustificada);
      expect(reaberta.registros[2].justificativa, 'Consulta médica');
    });
  });
}
