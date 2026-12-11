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

  Situacao get situacao => _situacao;

  // Troca a situação e apaga a justificativa quando ela não se aplica (R14).
  void mudarSituacao(Situacao novaSituacao) {
    _situacao = novaSituacao;

    if (novaSituacao != Situacao.faltaJustificada) {
      justificativa = '';
    }
  }

  // Diz se o aluno tem falta justificada, mas sem a justificativa (R13).
  bool get precisaDeJustificativa =>
      _situacao == Situacao.faltaJustificada && justificativa.trim().isEmpty;

  Map<String, dynamic> toJson() {
    return {
      'alunoId': aluno.id,
      'situacao': _situacao.name,
      // A justificativa só é salva para falta justificada (R14).
      if (_situacao == Situacao.faltaJustificada)
        'justificativa': justificativa.trim(),
    };
  }
}
