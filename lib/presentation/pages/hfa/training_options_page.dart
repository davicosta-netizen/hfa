import 'package:flutter/material.dart';
import 'package:exemplo1/core/data/workouts.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';
import 'package:exemplo1/presentation/widgets/hfa_scaffold.dart';
import 'package:exemplo1/presentation/widgets/menu_buttons.dart';
import 'week_planner_page.dart';
import 'workout_plan_page.dart';

/// Slide 5 – Treino HFA / Meu Treino.
class TrainingOptionsPage extends StatelessWidget {
  const TrainingOptionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return HfaScaffold(
      background: 'assets/bg/page5.jpg',
      child: MenuButtons(
        color: HfaColors.gym,
        items: [
          MenuItem(
            'Treino HFA',
            0.489,
            () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const WorkoutPlanPage(
                  background: 'assets/bg/page5.jpg',
                  plan: gymPlan,
                  panelColor: Color(0xE61E1E1E),
                  accent: Color(0xFFFFC107),
                ),
              ),
            ),
          ),
          MenuItem(
            'Meu Treino',
            0.656,
            () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const WeekPlannerPage(
                  background: 'assets/bg/page5.jpg',
                  title: 'Meu Treino',
                  subtitle: 'Escreva o treino de academia de cada dia',
                  hint: 'Ex.: Supino 4x10, Remada 3x12...',
                  storageKey: 'meu_treino',
                  panelColor: Color(0xE61E1E1E),
                  accent: Color(0xFFFFC107),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
