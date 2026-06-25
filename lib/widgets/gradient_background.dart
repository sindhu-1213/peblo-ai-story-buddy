import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  const GradientBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topCenter,
          radius: 1.4,
          colors: [
            Color(0xFF8B5CF6), // bright purple
            Color(0xFF5B21B6), // deep purple
            Color(0xFF2D1B69), // dark purple
            Color(0xFF12072E), // almost black
          ],
          stops: [
            0.0,
            0.35,
            0.7,
            1.0,
          ],
        ),
      ),
    );
  }
}