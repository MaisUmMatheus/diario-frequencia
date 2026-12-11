// As situações possíveis de um aluno na chamada.
enum Situacao {
  naoInformado('Não informado'),
  presente('Presente'),
  falta('Falta'),
  faltaJustificada('Falta justificada');

  final String texto;

  const Situacao(this.texto);
}
