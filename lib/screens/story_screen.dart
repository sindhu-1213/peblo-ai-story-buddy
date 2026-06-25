import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/story_provider.dart';
import '../widgets/audio_visualizer.dart';
import '../widgets/confetti_widget.dart';
import '../widgets/gradient_background.dart';
import '../widgets/quiz_card.dart';
import '../widgets/star_background.dart';
import '../widgets/story_animation_widget.dart';
import '../widgets/story_card.dart';

class StoryScreen extends ConsumerWidget {
  const StoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(storyProvider);
    final notifier = ref.read(storyProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          const GradientBackground(),
          const StarBackground(),
          SafeArea(
            child: Stack(
              children: [
                if (state == StoryState.success)
                  const ConfettiOverlay(),

                SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      if (state != StoryState.idle)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: IconButton(
                            icon: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                            ),
                            color: Colors.white,
                            onPressed: () => notifier.restart(),
                          ),
                        ),

                      if (state == StoryState.idle) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF6C63FF),
                                Color(0xFF8E7CFF),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.deepPurple.withValues(
                                  alpha: 0.25,
                                ),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              const StoryAnimationWidget(),
                              const SizedBox(height: 18),

                              Text(
                                'Peblo Story World',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.nunito(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                'Listen • Learn • Play',
                                style: GoogleFonts.nunito(
                                  fontSize: 16,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 30),
                      ],

                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 500),
                        child: _buildContent(
                          ref,
                          state,
                          notifier,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(
    WidgetRef ref,
    StoryState state,
    StoryNotifier notifier,
  ) {
    switch (state) {
      case StoryState.idle:
        return _buildStorySelection(ref);

      case StoryState.loaded:
      case StoryState.playing:
        return _buildStoryActions(ref, state);

      case StoryState.quiz:
        return SizedBox(
          height: MediaQuery.of(ref.context).size.height * 0.82,
          child: const Center(
            child: QuizCard(),
          ),
        );

      case StoryState.success:
        return Center(
          child: _buildSuccess(ref, notifier),
        );
    }
  }

  Widget _buildStorySelection(WidgetRef ref) {
    return Column(
      children: [
        StoryCard(
          title: "Pip's Lost Gear",
          icon: Icons.menu_book_rounded,
          onTap: () {
            ref
                .read(storyProvider.notifier)
                .selectAssignedStory();
          },
        ),

        const SizedBox(height: 18),

        StoryCard(
          title: "🎲 Surprise Me",
          icon: Icons.casino_rounded,
          onTap: () {
            ref
                .read(storyProvider.notifier)
                .selectRandomStory();
          },
        ),
      ],
    );
  }

  Widget _buildStoryActions(
    WidgetRef ref,
    StoryState state,
  ) {
    final notifier = ref.read(storyProvider.notifier);
    final isPlaying = state == StoryState.playing;

    return Column(
      children: [
        Text(
          notifier.storyTitle,
          textAlign: TextAlign.center,
          style: GoogleFonts.nunito(
            fontSize: 30,
            fontWeight: FontWeight.w900,
            color: const Color(0xFFFFD93D),
          ),
        ),

        const SizedBox(height: 20),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
              ),
            ],
          ),
          child: Column(
            children: [
              Text(
                notifier.storyText,
                style: GoogleFonts.nunito(
                  fontSize: 18,
                  height: 1.8,
                  color: Colors.white,
                ),
              ),

              if (isPlaying) ...[
                const SizedBox(height: 20),
                const AudioVisualizer(),
              ],
            ],
          ),
        ),

        const SizedBox(height: 24),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFD93D),
              foregroundColor: const Color(0xFF2D1B69),
              elevation: 12,
              minimumSize: const Size(
                double.infinity,
                65,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40),
              ),
            ),
            onPressed: isPlaying
                ? null
                : () => notifier.readStory(),
            icon: const Icon(
              Icons.play_arrow_rounded,
            ),
            label: Text(
              isPlaying
                  ? "Reading..."
                  : "Listen Story",
            ),
          ),
        ),

        const SizedBox(height: 14),

        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(
                color: Colors.white,
              ),
              minimumSize: const Size(
                double.infinity,
                60,
              ),
            ),
            onPressed: () => notifier.showQuiz(),
            icon: const Icon(
              Icons.quiz_rounded,
            ),
            label: const Text(
              "Take Quiz",
            ),
          ),
        ),

        const SizedBox(height: 14),

        TextButton.icon(
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
          ),
          onPressed: () => notifier.readStory(),
          icon: const Icon(
            Icons.replay_rounded,
          ),
          label: const Text(
            "Re-read",
          ),
        ),
      ],
    );
  }

  Widget _buildSuccess(
    WidgetRef ref,
    StoryNotifier notifier,
  ) {
    return SizedBox(
      height: MediaQuery.of(ref.context).size.height * 0.75,
      child: Center(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 32,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.15),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.emoji_events_rounded,
                size: 100,
                color: Color(0xFFFFD93D),
              ),

              const SizedBox(height: 20),

              Text(
                '🎉 Amazing Job!',
                textAlign: TextAlign.center,
                style: GoogleFonts.nunito(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: Colors.greenAccent,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                notifier.storyTitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.nunito(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: 260,
                height: 60,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFFFFF4D6),
                    foregroundColor:
                        const Color(0xFF8A6A00),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(40),
                    ),
                  ),
                  onPressed: () {
                    ref
                        .read(storyProvider.notifier)
                        .restart();
                  },
                  icon: const Icon(
                    Icons.home_rounded,
                  ),
                  label: const Text(
                    "Back Home",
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