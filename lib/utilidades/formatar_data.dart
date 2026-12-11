// Transforma uma data em texto no formato brasileiro, como 05/03/2026.
String formatarData(DateTime data) {
  final dia = data.day.toString().padLeft(2, '0');
  final mes = data.month.toString().padLeft(2, '0');

  return '$dia/$mes/${data.year}';
}

// Dias da semana na ordem do Dart: "weekday" vale 1 na segunda e 7 no domingo.
const _diasDaSemana = [
  'Segunda',
  'Terça',
  'Quarta',
  'Quinta',
  'Sexta',
  'Sábado',
  'Domingo',
];

// Data com o dia da semana na frente, como "Sexta, 11/12/2026".
String formatarDataComDiaDaSemana(DateTime data) {
  final diaDaSemana = _diasDaSemana[data.weekday - 1];

  return '$diaDaSemana, ${formatarData(data)}';
}
