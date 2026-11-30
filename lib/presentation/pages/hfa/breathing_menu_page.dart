import 'package:flutter/material.dart';
import 'package:exemplo1/core/data/workouts.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';
import 'package:exemplo1/presentation/widgets/hfa_scaffold.dart';
import 'package:exemplo1/presentation/widgets/menu_buttons.dart';
import 'breathing_videos_page.dart';
import 'material_page.dart';

/// Slide 3 – Respiração e Relaxamento.
class BreathingMenuPage extends StatelessWidget {
  const BreathingMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return HfaScaffold(
      background: 'assets/bg/page3.jpg',
      child: MenuButtons(
        color: HfaColors.night,
        items: [
          MenuItem(
            'Meditação/Respiração',
            0.484,
            () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const BreathingVideosPage()),
            ),
          ),
          MenuItem(
            'Material',
            0.623,
            () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const HfaMaterialPage(
                  background: 'assets/bg/page3.jpg',
                  title: 'Material de apoio',
                  subtitle: 'Respiração e relaxamento',
                  sections: breathingMaterial,
                  panelColor: Color(0xB3141446),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
