// Representa um aluno da escola.
class Aluno {
  // "final" significa que o valor não muda depois que o aluno é criado.
  final String id;
  final String nome;

  // Identificador da turma do aluno. É o vínculo entre aluno e turma.
  final String turmaId;

  // "required" obriga a informar o valor na hora de criar o aluno.
  const Aluno({required this.id, required this.nome, required this.turmaId});

  // Cria um aluno a partir de um item da lista "alunos" do JSON.
  factory Aluno.fromJson(Map<String, dynamic> json) {
    return Aluno(
      id: json['id'] as String,
      nome: json['nome'] as String,
      turmaId: json['turmaId'] as String,
    );
  }
}
