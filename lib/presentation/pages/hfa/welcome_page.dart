import 'package:flutter/material.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';
import 'package:exemplo1/presentation/widgets/hfa_scaffold.dart';
import 'package:exemplo1/presentation/widgets/menu_buttons.dart';
import 'home_page.dart';

/// Slide 1 – Boas-vindas.
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return HfaScaffold(
      background: 'assets/bg/page1.jpg',
      showBack: false,
      child: LayoutBuilder(builder: (context, c) {
        return Stack(
          children: [
            Align(
              alignment: const Alignment(0, 0.09),
              child: Text(
                'HEALTH FOR ALL',
                style: hfaText(c.maxWidth * 0.075).copyWith(letterSpacing: 2),
              ),
            ),
            MenuButtons(
              color: HfaColors.sky,
              widthFactor: 0.575,
              heightFactor: 0.068,
              items: [
                MenuItem(
                  'Bem Vindo!',
                  0.731,
                  () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const HomePage()),
                  ),
                ),
              ],
            ),
          ],
        );
      }),
    );
  }
}
