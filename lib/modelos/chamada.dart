import 'registro_aluno.dart';
import 'situacao.dart';
import 'turma.dart';

// A chamada de uma turma em uma data.
class Chamada {
  final Turma turma;
  final DateTime data;
  final List<RegistroAluno> registros;

  // Chamada nova: um registro por aluno e sem a hora, porque vale para o dia inteiro (R10).
  Chamada.nova({required this.turma, required DateTime data})
    : data = DateTime(data.year, data.month, data.day),
      registros = turma.alunos.map((aluno) => RegistroAluno(aluno)).toList() {
    // Ordem alfabética (R03).
    registros.sort((a, b) => a.aluno.nome.compareTo(b.aluno.nome));
  }

  // Recria uma chamada salva a partir do JSON.
  factory Chamada.fromJson(Map<String, dynamic> json, Turma turma) {
    final chamada = Chamada.nova(
      turma: turma,
      data: DateTime.parse(json['data'] as String),
    );

    for (final item in json['registros'] as List) {
      final registro = chamada.registros.firstWhere(
        (registro) => registro.aluno.id == item['alunoId'],
      );
      registro.mudarSituacao(Situacao.values.byName(item['situacao']));
      registro.justificativa = item['justificativa'] ?? '';
    }

    return chamada;
  }

  String get _dataParaSalvar => data.toIso8601String().substring(0, 10);

  // Identifica a chamada pela turma e pela data (R06).
  String get id => '${turma.id}_$_dataParaSalvar';

  // Prepara a chamada para ser salva, com tudo o que a R26 pede.
  Map<String, dynamic> toJson() {
    return {
      'turmaId': turma.id,
      'data': _dataParaSalvar,
      'registros': registros.map((registro) => registro.toJson()).toList(),
    };
  }

  int _contar(Situacao situacao) {
    return registros.where((registro) => registro.situacao == situacao).length;
  }

  // Totais mostrados na tela (R15).
  int get totalPresentes => _contar(Situacao.presente);

  int get totalAusentes =>
      _contar(Situacao.falta) + _contar(Situacao.faltaJustificada);

  int get totalNaoInformados => _contar(Situacao.naoInformado);

  // Datas futuras são bloqueadas (R09).
  // A data é guardada como meia-noite, então hoje nunca conta como futuro.
  bool get dataEhFutura => data.isAfter(DateTime.now());

  // Procura o que impede a chamada de ser salva (R09, R12 e R13).
  // Devolve a mensagem do problema, ou null se estiver tudo certo.
  String? verificarPendencias() {
    if (dataEhFutura) {
      return 'Não é possível fazer chamada em uma data futura.';
    }

    if (totalNaoInformados > 0) {
      return 'Informe a situação de todos os alunos. '
          'Pendentes: $totalNaoInformados.';
    }

    for (final registro in registros) {
      if (registro.precisaDeJustificativa) {
        return 'Escreva a justificativa de ${registro.aluno.nome}.';
      }
    }

    return null;
  }
}
