import 'package:flutter/material.dart';
import 'package:exemplo1/core/data/workouts.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';
import 'package:exemplo1/presentation/widgets/hfa_scaffold.dart';
import 'package:exemplo1/presentation/widgets/menu_buttons.dart';
import 'free_exercises_options_page.dart';
import 'material_page.dart';

/// Slide 6 – Exercícios Livres.
class FreeExercisesMenuPage extends StatelessWidget {
  const FreeExercisesMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return HfaScaffold(
      background: 'assets/bg/page6.jpg',
      child: MenuButtons(
        color: HfaColors.meadow,
        items: [
          MenuItem(
            'Exercícios/Personalização',
            0.446,
            () => Navigator.of(context).push(
              MaterialPageRoute(
                  builder: (_) => const FreeExercisesOptionsPage()),
            ),
          ),
          MenuItem(
            'Material',
            0.589,
            () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const HfaMaterialPage(
                  background: 'assets/bg/page6.jpg',
                  title: 'Material de apoio',
                  subtitle: 'Exercícios livres',
                  sections: bodyweightMaterial,
                  panelColor: Color(0xD91B5E20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
