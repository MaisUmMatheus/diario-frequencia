import 'package:flutter/material.dart';

// Cores do aplicativo, guardadas em um só lugar.
// Para trocar uma cor, basta mudar aqui, e todas as telas acompanham.
class Cores {
  // Azul do cabeçalho e dos botões, parecido com o do ícone.
  static const azul = Color(0xFF2F3E9E);

  // Fundo cinza bem claro, atrás dos cartões.
  static const fundo = Color(0xFFF4F5FA);

  // Cores de cada situação, usadas nos botões e nos totais.
  static const presente = Color(0xFF1E7A45);
  static const falta = Color(0xFFB3261E);
  static const faltaJustificada = Color(0xFF8A5300);

  // Fundos claros dos totais, um para cada tipo.
  static const fundoPresente = Color(0xFFDFF3E6);
  static const fundoAusente = Color(0xFFFBE1DF);
  static const fundoNaoInformado = Color(0xFFE5E7EF);

  // Textos secundários, como turno e datas.
  static const textoClaro = Color(0xFF5D6070);
}
