// Transforma uma data em texto no formato brasileiro, como 05/03/2026.
String formatarData(DateTime data) {
  // "padLeft" completa com zero à esquerda: 5 vira 05.
  final dia = data.day.toString().padLeft(2, '0');
  final mes = data.month.toString().padLeft(2, '0');

  return '$dia/$mes/${data.year}';
}
