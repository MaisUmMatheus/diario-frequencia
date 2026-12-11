import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../modelos/chamada.dart';
import '../modelos/turma.dart';

// Salva e abre as chamadas no armazenamento do navegador.
class ChamadaServico {
  final _armazenamento = SharedPreferencesAsync();

  static const _prefixo = 'chamada_';

  // Chave de cada chamada, como "chamada_T01_2026-12-10".
  String _montarChave(Chamada chamada) => '$_prefixo${chamada.id}';

  // Salva a chamada. A mesma chave substitui a anterior: no máximo uma por turma e data (R06 e R07).
  // Se o navegador recusar, o erro segue para a tela, que avisa o professor (R17).
  Future<void> salvar(Chamada chamada) async {
    final texto = jsonEncode(chamada.toJson());
    await _armazenamento.setString(_montarChave(chamada), texto);
  }

  // Abre a chamada salva desta turma e data. Se não houver, devolve uma nova.
  Future<Chamada> abrir(Turma turma, DateTime data) async {
    final chamadaNova = Chamada.nova(turma: turma, data: data);
    final texto = await _armazenamento.getString(_montarChave(chamadaNova));

    if (texto == null) return chamadaNova;

    return Chamada.fromJson(jsonDecode(texto) as Map<String, dynamic>, turma);
  }

  // Lista todas as chamadas salvas, da mais recente para a mais antiga.
  Future<List<Chamada>> listar(List<Turma> turmas) async {
    final chamadas = <Chamada>[];

    for (final chave in await _armazenamento.getKeys()) {
      // Ignora o que não for chamada.
      if (!chave.startsWith(_prefixo)) continue;

      final texto = await _armazenamento.getString(chave);
      if (texto == null) continue;

      final json = jsonDecode(texto) as Map<String, dynamic>;
      final turma = turmas.firstWhere((turma) => turma.id == json['turmaId']);
      chamadas.add(Chamada.fromJson(json, turma));
    }

    // No mesmo dia, ordena pelo nome da turma.
    chamadas.sort((a, b) {
      final ordemDaData = b.data.compareTo(a.data);
      if (ordemDaData != 0) return ordemDaData;
      return a.turma.nome.compareTo(b.turma.nome);
    });

    return chamadas;
  }
}
