import 'aluno.dart';
import 'situacao.dart';

// Guarda a situação de um aluno em uma chamada. É uma linha do diário.
class RegistroAluno {
  final Aluno aluno;

  // Todo aluno começa como "Não informado" (R11).
  // É privada para só poder mudar pelo método "mudarSituacao".
  Situacao _situacao = Situacao.naoInformado;

  String justificativa = '';

  RegistroAluno(this.aluno);

  // Permite ler a situação fora deste arquivo, mas não alterar.
  Situacao get situacao => _situacao;

  // Troca a situação e apaga a justificativa quando ela não se aplica (R14).
  void mudarSituacao(Situacao novaSituacao) {
    _situacao = novaSituacao;

    if (novaSituacao != Situacao.faltaJustificada) {
      justificativa = '';
    }
  }

  // Diz se o aluno tem falta justificada, mas sem a justificativa (R13).
  // "trim" tira os espaços das pontas. Se só havia espaços, sobra vazio.
  bool get precisaDeJustificativa =>
      _situacao == Situacao.faltaJustificada && justificativa.trim().isEmpty;

  // Prepara o registro para ser salvo.
  Map<String, dynamic> toJson() {
    return {
      'alunoId': aluno.id,
      // "name" é o nome da opção no enum, como "presente".
      'situacao': _situacao.name,
      // A justificativa só é salva para falta justificada (R14).
      if (_situacao == Situacao.faltaJustificada)
        'justificativa': justificativa.trim(),
    };
  }
}
