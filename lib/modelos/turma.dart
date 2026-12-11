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

  // Cria uma turma a partir de um item da lista "turmas" do JSON.
  // Recebe todos os alunos da escola e guarda somente os desta turma.
  factory Turma.fromJson(
    Map<String, dynamic> json,
    List<Aluno> todosOsAlunos,
  ) {
    final id = json['id'] as String;

    return Turma(
      id: id,
      nome: json['nome'] as String,
      turno: json['turno'] as String,
      // "where" funciona como um filtro: só passa quem tem o id desta turma.
      alunos: todosOsAlunos.where((aluno) => aluno.turmaId == id).toList(),
    );
  }

  // A quantidade é contada a partir da lista, e não escrita no JSON.
  // Assim, o número mostrado sempre combina com os alunos da turma.
  int get quantidadeDeAlunos => alunos.length;
}
