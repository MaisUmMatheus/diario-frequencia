import 'registro_aluno.dart';
import 'situacao.dart';
import 'turma.dart';

// A chamada de uma turma em uma data.
class Chamada {
  final Turma turma;
  final DateTime data;
  final List<RegistroAluno> registros;

  // Cria uma chamada nova, com um registro para cada aluno da turma.
  // A hora é descartada, porque a chamada vale para o dia inteiro (R10).
  Chamada.nova({required this.turma, required DateTime data})
    : data = DateTime(data.year, data.month, data.day),
      registros = turma.alunos.map((aluno) => RegistroAluno(aluno)).toList() {
    // Coloca os alunos em ordem alfabética (R03).
    registros.sort((a, b) => a.aluno.nome.compareTo(b.aluno.nome));
  }

  // Recria uma chamada salva a partir do JSON.
  factory Chamada.fromJson(Map<String, dynamic> json, Turma turma) {
    // Começa com uma chamada nova e depois preenche cada aluno.
    final chamada = Chamada.nova(
      turma: turma,
      data: DateTime.parse(json['data'] as String),
    );

    for (final item in json['registros'] as List) {
      final registro = chamada.registros.firstWhere(
        (registro) => registro.aluno.id == item['alunoId'],
      );
      registro.mudarSituacao(Situacao.values.byName(item['situacao']));
      // "??" usa o valor da direita quando o da esquerda é null.
      registro.justificativa = item['justificativa'] ?? '';
    }

    return chamada;
  }

  // Data no formato 2026-12-10, usado para salvar.
  String get _dataParaSalvar => data.toIso8601String().substring(0, 10);

  // Identifica a chamada pela turma e pela data (R06).
  // Duas chamadas da mesma turma no mesmo dia têm sempre o mesmo id.
  String get id => '${turma.id}_$_dataParaSalvar';

  // Prepara a chamada para ser salva, com tudo o que a R26 pede.
  Map<String, dynamic> toJson() {
    return {
      'turmaId': turma.id,
      'data': _dataParaSalvar,
      'registros': registros.map((registro) => registro.toJson()).toList(),
    };
  }

  // Conta quantos alunos estão em uma situação.
  int _contar(Situacao situacao) {
    return registros.where((registro) => registro.situacao == situacao).length;
  }

  // Totais mostrados na tela (R15).
  int get totalPresentes => _contar(Situacao.presente);

  // Ausentes soma os dois tipos de falta.
  int get totalAusentes =>
      _contar(Situacao.falta) + _contar(Situacao.faltaJustificada);

  int get totalNaoInformados => _contar(Situacao.naoInformado);

  // Datas futuras são bloqueadas (R09).
  // A data é guardada como meia-noite, então hoje nunca conta como futuro.
  bool get dataEhFutura => data.isAfter(DateTime.now());

  // Procura o que impede a chamada de ser salva (R09, R12 e R13).
  // Devolve a mensagem do problema, ou null se estiver tudo certo.
  // O "?" em "String?" indica que o resultado pode ser null (vazio).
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
