import 'package:flutter_tts/flutter_tts.dart';

class TTSService {
  final FlutterTts _flutterTts = FlutterTts();

  TTSService() {
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.4);// Speed (0.0 to 1.0)
    _flutterTts.setPitch(0.5);// Adjust pitch (0.5 to 2.0)
  }

  Future<void> speak(String text) async {
    await _flutterTts.stop(); // stop any ongoing speech
    await _flutterTts.speak(text);
  }
}
