import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  final FlutterTts _tts = FlutterTts();

  Future<void> init({
    required VoidCallback onComplete,
    required VoidCallback onError,
  }) async {
    await _tts.setVolume(1.0);
    await _tts.setLanguage('en-IN');
    await _tts.setSpeechRate(0.42);
    await _tts.setPitch(1.1);
    _tts.setCompletionHandler(onComplete);
    _tts.setErrorHandler((_) => onError());
  }

  Future<void> speak(String text) async {
    await _tts.speak(text);
  }

  Future<void> stop() async {
    await _tts.stop();
  }

  void dispose() {
    _tts.stop();
  }
}