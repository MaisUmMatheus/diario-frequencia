// As situações possíveis de um aluno na chamada.
// "enum" é uma lista fechada de opções: não existe outra além destas.
enum Situacao {
  naoInformado('Não informado'),
  presente('Presente'),
  falta('Falta'),
  faltaJustificada('Falta justificada');

  // Texto que aparece na tela para cada opção.
  final String texto;

  const Situacao(this.texto);
}
