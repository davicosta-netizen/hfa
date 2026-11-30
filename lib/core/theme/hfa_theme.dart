import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Cores extraídas dos slides do Health For All.
class HfaColors {
  static const Color sky = Color(0xFF7FC4FF); // botões da tela inicial
  static const Color night = Color(0xFF8C91F4); // botões de respiração
  static const Color gym = Color(0xFF454545); // botões de treino
  static const Color meadow = Color(0xFF8BC15D); // botões de exercícios
}

/// Fonte dos slides (Open Sans Bold, branca).
TextStyle hfaText(double size,
    {FontWeight weight = FontWeight.bold, Color color = Colors.white}) {
  return GoogleFonts.openSans(
    fontSize: size,
    fontWeight: weight,
    color: color,
  );
}
