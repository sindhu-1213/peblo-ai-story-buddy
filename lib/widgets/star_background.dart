import 'dart:math';
import 'package:flutter/material.dart';

class StarBackground extends StatefulWidget {
  const StarBackground({super.key});

  @override
  State<StarBackground> createState() =>
      _StarBackgroundState();
}

class _StarBackgroundState
    extends State<StarBackground>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return CustomPaint(
          size: Size.infinite,
          painter: StarPainter(
            _controller.value,
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class StarPainter extends CustomPainter {
  final double value;

  StarPainter(this.value);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    for (int i = 0; i < 28; i++) {

      final x =
          ((i * 71) % size.width).toDouble();

      final y =
          ((i * 43) % size.height).toDouble();

      final opacity =
          0.2 +
          ((sin(value * 6 + i) + 1) / 2) *
              0.8;

      paint.color =
          Colors.white.withOpacity(opacity);

      canvas.drawCircle(
        Offset(x, y),
        2,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(
      covariant CustomPainter oldDelegate) {
    return true;
  }
}