
import 'package:flutter/material.dart';
import '../providers/story_provider.dart';

class BuddyWidget extends StatefulWidget {
  final StoryState state;

  const BuddyWidget({
    super.key,
    required this.state,
  });

  @override
  State<BuddyWidget> createState() => _BuddyWidgetState();
}

class _BuddyWidgetState extends State<BuddyWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _getBuddyColor() {
    return switch (widget.state) {
      StoryState.idle => const Color(0xFF6C63FF),
      StoryState.loaded => const Color(0xFF8E7CFF),
      StoryState.playing => const Color(0xFF43B9F5),
      StoryState.quiz => const Color(0xFFFFB347),
      StoryState.success => const Color(0xFF4CAF50),
    };
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final floatOffset =
            (_controller.value - 0.5) * 12;

        double scale = 1.0;

        if (widget.state == StoryState.playing) {
          scale = 1 + (_controller.value * 0.08);
        }

        return Transform.translate(
          offset: Offset(0, floatOffset),
          child: Transform.scale(
            scale: scale,
            child: child,
          ),
        );
      },
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        child: Container(
          key: ValueKey(widget.state),
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _getBuddyColor(),
            boxShadow: [
              BoxShadow(
                color: _getBuddyColor().withValues(alpha: 0.45),
                blurRadius: 28,
                spreadRadius: 8,
              ),
            ],
          ),
          child: Center(
            child: Image.asset(
              'assets/images/book.jpg',
              width: 90,
              height: 90,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}

