import 'package:flutter/material.dart';

class AudioVisualizer extends StatefulWidget {
  const AudioVisualizer({super.key});

  @override
  State<AudioVisualizer> createState() =>
      _AudioVisualizerState();
}

class _AudioVisualizerState
    extends State<AudioVisualizer>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget buildBar(double height) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        return Container(
          width: 8,
          height: height + (controller.value * 25),
          decoration: BoxDecoration(
            color: const Color(0xFFFFD93D),
            borderRadius: BorderRadius.circular(20),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        buildBar(18),
        const SizedBox(width: 6),
        buildBar(35),
        const SizedBox(width: 6),
        buildBar(55),
        const SizedBox(width: 6),
        buildBar(35),
        const SizedBox(width: 6),
        buildBar(18),
      ],
    );
  }
}