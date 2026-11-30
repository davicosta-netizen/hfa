import 'package:flutter/material.dart';
import 'package:exemplo1/core/data/workouts.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';
import 'package:exemplo1/presentation/widgets/hfa_scaffold.dart';
import 'package:exemplo1/presentation/widgets/menu_buttons.dart';
import 'material_page.dart';
import 'training_options_page.dart';

/// Slide 4 – Treinos (academia).
class TrainingMenuPage extends StatelessWidget {
  const TrainingMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return HfaScaffold(
      background: 'assets/bg/page4.jpg',
      child: MenuButtons(
        color: HfaColors.gym,
        items: [
          MenuItem(
            'Treinos/Personalização',
            0.489,
            () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const TrainingOptionsPage()),
            ),
          ),
          MenuItem(
            'Material',
            0.656,
            () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const HfaMaterialPage(
                  background: 'assets/bg/page4.jpg',
                  title: 'Material de apoio',
                  subtitle: 'Treinos de academia',
                  sections: gymMaterial,
                  panelColor: Color(0xCC1E1E1E),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
