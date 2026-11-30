import 'package:flutter/material.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';
import 'package:exemplo1/presentation/widgets/hfa_scaffold.dart';
import 'package:exemplo1/presentation/widgets/menu_buttons.dart';
import 'breathing_menu_page.dart';
import 'training_menu_page.dart';
import 'free_exercises_menu_page.dart';
import 'stopwatch_page.dart';

/// Slide 2 – Menu principal.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _go(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return HfaScaffold(
      background: 'assets/bg/page2.jpg',
      child: LayoutBuilder(builder: (context, c) {
        final size = c.maxWidth * 0.2;
        return Stack(
          children: [
            MenuButtons(
              color: HfaColors.sky,
              items: [
                MenuItem('Respiração e\nRelaxamento', 0.411,
                    () => _go(context, const BreathingMenuPage())),
                MenuItem('Treinos', 0.534,
                    () => _go(context, const TrainingMenuPage())),
                MenuItem('Exercícios Livres', 0.656,
                    () => _go(context, const FreeExercisesMenuPage())),
              ],
            ),
            // Cronômetro (ícone desenhado no canto inferior esquerdo).
            Positioned(
              left: c.maxWidth * 0.02,
              bottom: c.maxHeight * 0.005,
              width: size,
              height: size,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => _go(context, const StopwatchPage()),
                child: const Tooltip(message: 'Cronômetro'),
              ),
            ),
          ],
        );
      }),
    );
  }
}
