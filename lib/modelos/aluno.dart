// Representa um aluno da escola.
class Aluno {
  final String id;
  final String nome;

  // Vínculo do aluno com a turma (R25).
  final String turmaId;

  const Aluno({required this.id, required this.nome, required this.turmaId});

  factory Aluno.fromJson(Map<String, dynamic> json) {
    return Aluno(
      id: json['id'] as String,
      nome: json['nome'] as String,
      turmaId: json['turmaId'] as String,
    );
  }
}
