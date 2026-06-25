import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';

class ConfettiOverlay extends StatefulWidget {
  const ConfettiOverlay({super.key});

  @override
  State<ConfettiOverlay> createState() =>
      _ConfettiOverlayState();
}

class _ConfettiOverlayState
    extends State<ConfettiOverlay> {
  late ConfettiController _leftController;
  late ConfettiController _rightController;

  @override
  void initState() {
    super.initState();

    _leftController = ConfettiController(
      duration: const Duration(seconds: 4),
    );

    _rightController = ConfettiController(
      duration: const Duration(seconds: 4),
    );

    _leftController.play();
    _rightController.play();
  }

  @override
  void dispose() {
    _leftController.dispose();
    _rightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          // LEFT CANNON
          Align(
            alignment: Alignment.topLeft,
            child: ConfettiWidget(
              confettiController: _leftController,
              blastDirection: pi / 4,
              emissionFrequency: 0.05,
              numberOfParticles: 25,
              maxBlastForce: 25,
              minBlastForce: 10,
              gravity: 0.15,
              shouldLoop: false,
              colors: const [
                Color(0xFFFFD93D),
                Color(0xFFFF6B6B),
                Color(0xFF6C63FF),
                Color(0xFF43B9F5),
                Color(0xFF4CAF50),
              ],
            ),
          ),

          // RIGHT CANNON
          Align(
            alignment: Alignment.topRight,
            child: ConfettiWidget(
              confettiController: _rightController,
              blastDirection: 3 * pi / 4,
              emissionFrequency: 0.05,
              numberOfParticles: 25,
              maxBlastForce: 25,
              minBlastForce: 10,
              gravity: 0.15,
              shouldLoop: false,
              colors: const [
                Color(0xFFFFD93D),
                Color(0xFFFF6B6B),
                Color(0xFF6C63FF),
                Color(0xFF43B9F5),
                Color(0xFF4CAF50),
              ],
            ),
          ),

          // CENTER STARS
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 60),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.star,
                    color: Colors.amber,
                    size: 40,
                  ),
                  SizedBox(width: 10),
                  Icon(
                    Icons.emoji_events,
                    color: Colors.orange,
                    size: 48,
                  ),
                  SizedBox(width: 10),
                  Icon(
                    Icons.star,
                    color: Colors.amber,
                    size: 40,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}