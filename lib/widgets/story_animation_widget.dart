import 'dart:math';
import 'package:flutter/material.dart';

class StoryAnimationWidget extends StatefulWidget {
  const StoryAnimationWidget({super.key});

  @override
  State<StoryAnimationWidget> createState() =>
      _StoryAnimationWidgetState();
}

class _StoryAnimationWidgetState
    extends State<StoryAnimationWidget>
    with TickerProviderStateMixin {

  late AnimationController _floatController;
  late AnimationController _rotateController;

  @override
  void initState() {
    super.initState();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _floatController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [

          // Rotating Glow Ring
          AnimatedBuilder(
            animation: _rotateController,
            builder: (context, child) {
              return Transform.rotate(
                angle: _rotateController.value * pi * 2,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.yellow.withValues(alpha: 0.25),
                        Colors.orange.withValues(alpha: 0.12),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              );
            },
          ),

          // Floating Main Circle
          AnimatedBuilder(
            animation: _floatController,
            builder: (context, child) {
              final offset =
                  sin(_floatController.value * pi * 2) * 12;

              return Transform.translate(
                offset: Offset(0, offset),
                child: child,
              );
            },
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.15),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.2),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.yellow.withValues(alpha: 0.35),
                    blurRadius: 40,
                    spreadRadius: 8,
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  '📚',
                  style: TextStyle(
                    fontSize: 72,
                  ),
                ),
              ),
            ),
          ),

          // Sparkle 1
          Positioned(
            top: 25,
            left: 30,
            child: Icon(
              Icons.auto_awesome,
              color: Colors.yellow.shade300,
              size: 26,
            ),
          ),

          // Sparkle 2
          Positioned(
            right: 25,
            top: 55,
            child: Icon(
              Icons.star,
              color: Colors.pink.shade300,
              size: 22,
            ),
          ),

          // Sparkle 3
          Positioned(
            bottom: 35,
            right: 45,
            child: Icon(
              Icons.auto_awesome,
              color: Colors.cyan.shade300,
              size: 20,
            ),
          ),

          // Sparkle 4
          Positioned(
            bottom: 45,
            left: 35,
            child: Icon(
              Icons.star,
              color: Colors.orange.shade300,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}