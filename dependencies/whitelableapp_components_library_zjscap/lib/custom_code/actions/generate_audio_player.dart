// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:audioplayers/audioplayers.dart';

final AudioPlayer _ffAudioPlayer = AudioPlayer()
  ..setPlayerMode(PlayerMode.mediaPlayer);

String? _currentUrl;
bool _isPlaying = false;

Future generateAudioPlayer(String audioUrl, bool playAudio) async {
  try {
    if (_currentUrl != audioUrl) {
      await _ffAudioPlayer.stop();
      _currentUrl = audioUrl;
      _isPlaying = false;
    }

    if (playAudio) {
      if (_ffAudioPlayer.state == PlayerState.paused &&
          _currentUrl == audioUrl) {
        await _ffAudioPlayer.resume();
      } else {
        await _ffAudioPlayer.play(UrlSource(audioUrl));
      }
      _isPlaying = true;
    } else {
      await _ffAudioPlayer.pause();
      _isPlaying = false;
    }

    _ffAudioPlayer.onPlayerComplete.listen((_) {
      _isPlaying = false;
    });
  } catch (e, st) {
    debugPrint('generateAudioPlayer error: $e\n$st');
  }
}
