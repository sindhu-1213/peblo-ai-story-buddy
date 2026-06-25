import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/story_data.dart';
import '../models/quiz_model.dart';
import '../models/story_model.dart';
import '../services/tts_service.dart';

enum StoryState {
  idle,
  loaded,
  playing,
  quiz,
  success,
}

class StoryNotifier extends StateNotifier<StoryState> {
  final TtsService _tts = TtsService();
  final Random _random = Random();

  late StoryModel currentStory;

  StoryNotifier() : super(StoryState.idle) {
    _loadDefaultStory();

    _tts.init(
      onComplete: _onAudioComplete,
      onError: _onAudioError,
    );
  }

  // Quiz State
  String? selectedAnswer;
  bool isWrong = false;

  // Gamification
  int stars = 0;
  int level = 1;
  double progress = 0.0;

  // Getters
  QuizModel get quiz => currentStory.quiz;

  String get storyText => currentStory.story;

  String get storyTitle => currentStory.title;

  int get currentStars => stars;

  int get currentLevel => level;

  double get currentProgress => progress;

  void _loadDefaultStory() {
    currentStory = StoryModel(
      title: "Pip's Lost Gear",
      story:
          "Once upon a time, a clever little robot named Pip lost his shiny blue gear in the Whispering Woods. He searched near rivers, under trees and beside rocks. Finally, a friendly squirrel helped Pip find the gear under a mushroom. Pip thanked the squirrel happily.",
      quiz: QuizModel(
        question: "What colour was Pip's lost gear?",
        options: [
          "Red",
          "Green",
          "Blue",
          "Yellow",
        ],
        answer: "Blue",
      ),
    );
  }

  void selectAssignedStory() {
    _tts.stop();

    _loadDefaultStory();

    selectedAnswer = null;
    isWrong = false;

    state = StoryState.loaded;
  }

  void selectRandomStory() {
    _tts.stop();

    StoryModel randomStory;

    do {
      randomStory =
          stories[_random.nextInt(stories.length)];
    } while (
        stories.length > 1 &&
        randomStory.title == currentStory.title);

    currentStory = randomStory;

    selectedAnswer = null;
    isWrong = false;

    state = StoryState.loaded;
  }

  Future<void> readStory() async {
    selectedAnswer = null;
    isWrong = false;

    state = StoryState.playing;

    try {
      await _tts.speak(currentStory.story);
    } catch (_) {
      state = StoryState.loaded;
    }
  }

  void showQuiz() {
    _tts.stop();
    state = StoryState.quiz;
  }

  void _onAudioComplete() {
    state = StoryState.quiz;
  }

  void _onAudioError() {
    state = StoryState.loaded;
  }

  void selectAnswer(String answer) {
    selectedAnswer = answer;

    if (answer == quiz.answer) {
      stars += 10;

      progress += 0.25;

      if (progress >= 1.0) {
        progress = 0.0;
        level++;
      }

      _tts.stop();

      state = StoryState.success;
    } else {
      isWrong = true;
    }
  }

  void resetWrong() {
    isWrong = false;
  }

  void restart() {
    _tts.stop();

    selectedAnswer = null;
    isWrong = false;

    state = StoryState.idle;
  }

  @override
  void dispose() {
    _tts.dispose();
    super.dispose();
  }
}

final storyProvider =
    StateNotifierProvider<StoryNotifier, StoryState>(
  (ref) => StoryNotifier(),
);