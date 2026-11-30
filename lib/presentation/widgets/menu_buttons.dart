import 'package:flutter/material.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';

class MenuItem {
  final String label;
  final double centerY; // posição vertical (0 = topo, 1 = base) igual ao slide
  final VoidCallback onTap;
  const MenuItem(this.label, this.centerY, this.onTap);
}

/// Botões em formato de pílula posicionados como nos slides.
class MenuButtons extends StatelessWidget {
  final List<MenuItem> items;
  final Color color;
  final double widthFactor;
  final double heightFactor;

  const MenuButtons({
    super.key,
    required this.items,
    required this.color,
    this.widthFactor = 0.675,
    this.heightFactor = 0.08,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final w = c.maxWidth;
      final h = c.maxHeight;
      final bw = w * widthFactor;
      final bh = h * heightFactor;
      return Stack(
        children: [
          for (final item in items)
            Positioned(
              left: (w - bw) / 2,
              top: h * item.centerY - bh / 2,
              width: bw,
              height: bh,
              child: Material(
                color: color,
                shape: const StadiumBorder(),
                child: InkWell(
                  customBorder: const StadiumBorder(),
                  onTap: item.onTap,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          item.label,
                          textAlign: TextAlign.center,
                          style: hfaText(w * 0.058),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }
}
