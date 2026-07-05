import 'package:flutter_tts/flutter_tts.dart';
import 'package:audioplayers/audioplayers.dart';

class AudioService {
  final FlutterTts _tts = FlutterTts();
  final AudioPlayer _player = AudioPlayer();

  Future<void> speak(String text, {String language = 'es-ES'}) async {
    await _tts.setLanguage(language);
    await _tts.speak(text);
  }

  Future<void> playLocal(String path) async {
    await _player.play(AssetSource(path));
  }

  Future<void> playRemote(String url) async {
    await _player.play(UrlSource(url));
  }

  void stop() {
    _tts.stop();
    _player.stop();
  }
}
