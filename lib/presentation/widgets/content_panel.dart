import 'package:flutter/material.dart';
import 'package:exemplo1/core/theme/hfa_theme.dart';

/// Painel translúcido para colocar texto por cima dos fundos ilustrados.
class ContentPanel extends StatelessWidget {
  final Widget child;
  final Color color;
  final EdgeInsets padding;

  const ContentPanel({
    super.key,
    required this.child,
    this.color = const Color(0xB3000000),
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
      ),
      child: child,
    );
  }
}

/// Cabeçalho de página (título + subtítulo).
class PageTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  const PageTitle(this.title, {super.key, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: hfaText(24)),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(subtitle!,
              style: hfaText(14, weight: FontWeight.w500, color: Colors.white70)),
        ],
      ],
    );
  }
}
