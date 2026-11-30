import 'package:flutter/material.dart';

/// Tela com o fundo ilustrado dos slides, limitada à largura de um celular
/// (útil quando o app roda no navegador ou no desktop).
class HfaScaffold extends StatelessWidget {
  final String background;
  final Widget child;
  final bool showBack;
  final Color backColor;

  const HfaScaffold({
    super.key,
    required this.background,
    required this.child,
    this.showBack = true,
    this.backColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                background,
                fit: BoxFit.cover,
                alignment: Alignment.bottomCenter,
              ),
              child,
              if (showBack)
                SafeArea(
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: IconButton(
                        icon: Icon(Icons.arrow_back_ios_new_rounded,
                            color: backColor),
                        tooltip: 'Voltar',
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
