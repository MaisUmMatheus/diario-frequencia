import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'telas/tela_turmas.dart';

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
      // O Flutter monta todas as cores a partir desta cor principal.
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      // Deixa em português os textos do próprio Flutter, como o calendário.
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('pt', 'BR')],
      home: const TelaTurmas(),
    );
  }
}
