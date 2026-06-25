import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/story_provider.dart';

class QuizCard extends ConsumerStatefulWidget {
  const QuizCard({super.key});

  @override
  ConsumerState<QuizCard> createState() => _QuizCardState();
}

class _QuizCardState extends ConsumerState<QuizCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _shakeController;

  @override
  void initState() {
    super.initState();

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _shakeCard() {
    HapticFeedback.heavyImpact();
    _shakeController.forward(from: 0);
  }

  double _shakeValue(double value) {
    return math.sin(value * math.pi * 8);
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(storyProvider.notifier);
    final quiz = notifier.quiz;

    return AnimatedBuilder(
      animation: _shakeController,
      builder: (context, child) {
        final offset =
            _shakeValue(_shakeController.value) * 10;

        return Transform.translate(
          offset: Offset(offset, 0),
          child: child,
        );
      },
      child: Center(
        child: Container(
          constraints: const BoxConstraints(
            maxWidth: 600,
          ),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 32,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            color: Colors.white.withValues(alpha: 0.12),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.15),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Text(
                  "🧠 QUIZ TIME",
                  style: GoogleFonts.nunito(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                  ),
                ),
              ),

              const SizedBox(height: 28),

              Text(
                quiz.question,
                textAlign: TextAlign.center,
                style: GoogleFonts.nunito(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 32),

              ...quiz.options.map(
                (option) => Padding(
                  padding:
                      const EdgeInsets.only(bottom: 16),
                  child: _QuizOption(
                    option: option,
                    onTap: () {
                      if (option != quiz.answer) {
                        _shakeCard();
                      }

                      notifier.selectAnswer(option);
                    },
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

class _QuizOption extends StatelessWidget {
  final String option;
  final VoidCallback onTap;

  const _QuizOption({
    required this.option,
    required this.onTap,
  });

  List<Color> _getGradient() {
    switch (option.toLowerCase()) {
      case 'red':
        return const [
          Color(0xFFFF6B6B),
          Color(0xFFFF8787),
        ];

      case 'green':
        return const [
          Color(0xFF22C55E),
          Color(0xFF4ADE80),
        ];

      case 'blue':
        return const [
          Color(0xFF3B82F6),
          Color(0xFF60A5FA),
        ];

      case 'yellow':
        return const [
          Color(0xFFFFD93D),
          Color(0xFFFFE66D),
        ];

      default:
        return const [
          Color(0xFF8B5CF6),
          Color(0xFFA78BFA),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final gradient = _getGradient();

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            vertical: 20,
            horizontal: 20,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              colors: gradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color:
                    gradient.first.withValues(alpha: 0.4),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Text(
            option,
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}