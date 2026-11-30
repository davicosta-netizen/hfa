import 'package:flutter/material.dart';
import 'colors.dart';
//import 'package:google_fonts/google_fonts.dart';

//Classe Estática para armazenar os estilos de texto do aplicativo
/*class TextStyles {
  // Estilo para títulos grandes
  static const TextStyle headlineLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.secondary,
  );

  // Estilo para títulos médios
  static const TextStyle headlineMedium = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.secondary,
  );

  // Estilo para textos comuns
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 14,
    color: AppColors.textPrimary,
  );

  // Estilo para títulos no AppBar
  static const TextStyle appBarTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.background,
  );

  // Estilo para botões
  static const TextStyle button = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.background,
  );

  // Estilo para textos de erro
  static const TextStyle error = TextStyle(
    fontSize: 14,
    color: AppColors.error,
  );
}*/



// Classe Estática para armazenar os estilos de texto do aplicativo
class TextStyles {
  // Estilo para títulos grandes
  static const TextStyle headlineLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.secondary,
  );

  // Estilo para títulos médios
  static const TextStyle headlineMedium = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.secondary,
  );

  // Estilo para textos comuns
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 14,
    color: AppColors.textPrimary,
  );

  // Estilo para títulos no AppBar
  static const TextStyle appBarTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.background,
  );

  // Estilo para botões
  static const TextStyle button = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.background,
  );

  // Estilo para textos de erro
  static const TextStyle error = TextStyle(
    fontSize: 14,
    color: AppColors.error,
  );

  // --- NOVOS ESTILOS ---

  // a) Fonte instalada manualmente
  static const TextStyle fontManual = TextStyle(
    fontFamily: 'RubikBubbles',
    fontSize: 40,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  // b) Fonte utilizando Google Fonts (getter dinâmico)
  //static TextStyle get googleFonts => GoogleFonts.roboto(
      //  fontSize: 40,
      //  fontWeight: FontWeight.bold,
     //   color: AppColors.textPrimary,
     // );
}