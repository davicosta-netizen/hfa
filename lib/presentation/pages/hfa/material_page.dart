import 'package:flutter/material.dart';
import 'package:exemplo1/core/data/workouts.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';
import 'package:exemplo1/presentation/widgets/content_panel.dart';
import 'package:exemplo1/presentation/widgets/hfa_scaffold.dart';

/// Página "Material" (textos de apoio) usada nas três áreas do app.
class HfaMaterialPage extends StatelessWidget {
  final String background;
  final String title;
  final String subtitle;
  final List<MaterialSection> sections;
  final Color panelColor;

  const HfaMaterialPage({
    super.key,
    required this.background,
    required this.title,
    required this.subtitle,
    required this.sections,
    required this.panelColor,
  });

  @override
  Widget build(BuildContext context) {
    return HfaScaffold(
      background: background,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 56, 16, 24),
          children: [
            PageTitle(title, subtitle: subtitle),
            const SizedBox(height: 16),
            for (final s in sections)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ContentPanel(
                  color: panelColor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.title, style: hfaText(16)),
                      const SizedBox(height: 6),
                      Text(
                        s.text,
                        style: hfaText(14,
                            weight: FontWeight.w500, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
