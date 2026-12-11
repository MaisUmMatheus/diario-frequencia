import 'aluno.dart';

// Representa uma turma e os alunos que fazem parte dela.
class Turma {
  final String id;
  final String nome;
  final String turno;
  final List<Aluno> alunos;

  const Turma({
    required this.id,
    required this.nome,
    required this.turno,
    required this.alunos,
  });

  // Cria a turma a partir do JSON, guardando só os alunos dela.
  factory Turma.fromJson(Map<String, dynamic> json, List<Aluno> todosOsAlunos) {
    final id = json['id'] as String;

    return Turma(
      id: id,
      nome: json['nome'] as String,
      turno: json['turno'] as String,
      alunos: todosOsAlunos.where((aluno) => aluno.turmaId == id).toList(),
    );
  }

  // Calculada a partir da lista, para sempre combinar com os alunos da turma.
  int get quantidadeDeAlunos => alunos.length;
}
