import 'package:flutter/material.dart';

class FadeInItem extends StatelessWidget {
  final Widget child;
  final int index; // Agregamos index para que no todas animen al mismo tiempo

  const FadeInItem({
    super.key, 
    required this.child, 
    this.index = 0
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      // Retraso opcional basado en el índice para efecto cascada
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 400 + (index * 100).clamp(0, 400)),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}