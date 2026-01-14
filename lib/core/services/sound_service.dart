import 'package:audioplayers/audioplayers.dart';

/// Service for playing sound effects
class SoundService {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _soundEnabled = true;

  bool get soundEnabled => _soundEnabled;

  void setSoundEnabled(bool enabled) {
    _soundEnabled = enabled;
  }

  /// Play the cash register sound effect
  Future<void> playCashRegisterSound() async {
    if (!_soundEnabled) return;

    try {
      await _audioPlayer.stop();
      await _audioPlayer.play(AssetSource('sounds/cash-register-kaching.mp3'));
    } catch (e) {
      // Silently fail if sound can't be played
    }
  }

  /// Stop any currently playing sound
  Future<void> stop() async {
    try {
      await _audioPlayer.stop();
    } catch (e) {
      // Silently fail
    }
  }

  /// Dispose the audio player
  void dispose() {
    _audioPlayer.dispose();
  }
}
