import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'telas/tela_inicial.dart';
import 'utilidades/cores.dart';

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
        colorSchemeSeed: Cores.azul,
        scaffoldBackgroundColor: Cores.fundo,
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
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('pt', 'BR')],
      home: const TelaInicial(),
    );
  }
}
