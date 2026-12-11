import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'telas/tela_inicial.dart';
import 'utilidades/cores.dart';

// O aplicativo começa a ser executado aqui.
void main() {
  runApp(const DiarioFrequenciaApp());
}

// Configurações gerais do aplicativo: nome, cores e primeira tela.
class DiarioFrequenciaApp extends StatelessWidget {
  const DiarioFrequenciaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Diário de frequência',
      theme: ThemeData(
        // O Flutter monta as outras cores a partir do azul do aplicativo.
        colorSchemeSeed: Cores.azul,
        scaffoldBackgroundColor: Cores.fundo,
        // Cartões brancos, com borda fina e cantos arredondados.
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFFE1E3EC)),
          ),
        ),
      ),
      // Deixa em português os textos do próprio Flutter, como o calendário.
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('pt', 'BR')],
      home: const TelaInicial(),
    );
  }
}
