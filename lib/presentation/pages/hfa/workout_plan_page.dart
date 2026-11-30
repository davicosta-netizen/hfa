import 'package:flutter/material.dart';
import 'package:exemplo1/core/data/workouts.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';
import 'package:exemplo1/presentation/widgets/content_panel.dart';
import 'package:exemplo1/presentation/widgets/exercise_video_sheet.dart';
import 'package:exemplo1/presentation/widgets/hfa_scaffold.dart';

/// Treino sugerido pelo HFA (academia ou peso do corpo).
class WorkoutPlanPage extends StatefulWidget {
  final String background;
  final WorkoutPlan plan;
  final Color panelColor;
  final Color accent;

  const WorkoutPlanPage({
    super.key,
    required this.background,
    required this.plan,
    required this.panelColor,
    required this.accent,
  });

  @override
  State<WorkoutPlanPage> createState() => _WorkoutPlanPageState();
}

class _WorkoutPlanPageState extends State<WorkoutPlanPage> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final plan = widget.plan;
    final day = plan.days[_selected];
    return HfaScaffold(
      background: widget.background,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 56, 16, 24),
          children: [
            PageTitle(plan.name),
            const SizedBox(height: 10),
            ContentPanel(
              color: widget.panelColor,
              child: Text(
                plan.intro,
                style:
                    hfaText(13, weight: FontWeight.w500, color: Colors.white),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var i = 0; i < plan.days.length; i++)
                  ChoiceChip(
                    label: Text(
                      plan.days[i].title,
                      style: hfaText(13,
                          color: i == _selected ? Colors.black : Colors.white),
                    ),
                    selected: i == _selected,
                    selectedColor: widget.accent,
                    backgroundColor: const Color(0x99000000),
                    side: BorderSide.none,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _selected = i),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            ContentPanel(
              color: widget.panelColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(day.title, style: hfaText(20, color: widget.accent)),
                  Text(day.focus,
                      style: hfaText(13,
                          weight: FontWeight.w500, color: Colors.white70)),
                  const SizedBox(height: 6),
                  Text(
                    'Toque em um exercício para ver o vídeo de como fazer.',
                    style: hfaText(12,
                        weight: FontWeight.w500, color: Colors.white70),
                  ),
                  const SizedBox(height: 6),
                  for (var i = 0; i < day.exercises.length; i++)
                    InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => showExerciseVideo(
                        context,
                        exercise: day.exercises[i],
                        panelColor: widget.panelColor,
                        accent: widget.accent,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: widget.accent,
                              child: Text('${i + 1}',
                                  style: hfaText(12, color: Colors.black)),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(day.exercises[i].name,
                                  style: hfaText(14,
                                      weight: FontWeight.w600,
                                      color: Colors.white)),
                            ),
                            const SizedBox(width: 8),
                            Text(day.exercises[i].detail,
                                style: hfaText(13, color: widget.accent)),
                            const SizedBox(width: 6),
                            Icon(Icons.play_circle_fill,
                                color: widget.accent, size: 24),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ContentPanel(
              color: widget.panelColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Dicas', style: hfaText(16)),
                  const SizedBox(height: 6),
                  for (final tip in plan.tips)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('• ', style: hfaText(14, color: widget.accent)),
                          Expanded(
                            child: Text(tip,
                                style: hfaText(13,
                                    weight: FontWeight.w500,
                                    color: Colors.white)),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
