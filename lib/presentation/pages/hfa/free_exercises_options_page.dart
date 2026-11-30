import 'package:flutter/material.dart';
import 'package:exemplo1/core/data/workouts.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';
import 'package:exemplo1/presentation/widgets/hfa_scaffold.dart';
import 'package:exemplo1/presentation/widgets/menu_buttons.dart';
import 'week_planner_page.dart';
import 'workout_plan_page.dart';

/// Slide 7 – Exercícios HFA / Meus Exercícios.
class FreeExercisesOptionsPage extends StatelessWidget {
  const FreeExercisesOptionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return HfaScaffold(
      background: 'assets/bg/page7.jpg',
      child: MenuButtons(
        color: HfaColors.meadow,
        items: [
          MenuItem(
            'Exercícios HFA',
            0.446,
            () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const WorkoutPlanPage(
                  background: 'assets/bg/page7.jpg',
                  plan: bodyweightPlan,
                  panelColor: Color(0xE61B5E20),
                  accent: Color(0xFFFFEB3B),
                ),
              ),
            ),
          ),
          MenuItem(
            'Meus Exercícios',
            0.589,
            () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const WeekPlannerPage(
                  background: 'assets/bg/page7.jpg',
                  title: 'Meus Exercícios',
                  subtitle: 'Escreva os exercícios de cada dia',
                  hint: 'Ex.: 3x15 agachamentos, prancha 30 s...',
                  storageKey: 'meus_exercicios',
                  panelColor: Color(0xE61B5E20),
                  accent: Color(0xFFFFEB3B),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
