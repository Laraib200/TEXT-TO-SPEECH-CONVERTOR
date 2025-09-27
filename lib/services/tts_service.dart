// lib/services/tts_service.dart
import 'package:flutter/foundation.dart'; // ✅ for kIsWeb, Uint8List, debugPrint
import 'package:http/http.dart' as http;
import 'package:audioplayers/audioplayers.dart'; // ✅ cross-platform audio
import 'package:flutter_application_1/utils/constants.dart';

import 'dart:io' show File; // ✅ safe, wrapped in kIsWeb check
import 'package:path_provider/path_provider.dart' show getTemporaryDirectory;

class TtsService {
  /// Mobile/Desktop → returns File
  /// Web → plays audio directly, returns null
  static Future<File?> textToSpeech(String text) async {
    try {
      final url =
          Uri.parse("https://api.elevenlabs.io/v1/text-to-speech/$voiceId");

      final response = await http.post(
        url,
        headers: {
          "Accept": "audio/mpeg",
          "Content-Type": "application/json",
          "xi-api-key": apiKey,
        },
        body: '''
        {
          "text": "$text",
          "voice_settings": {
            "stability": 0.5,
            "similarity_boost": 0.5
          }
        }
        ''',
      );

      if (response.statusCode == 200) {
        Uint8List bytes = response.bodyBytes;

        final player = AudioPlayer();

        if (kIsWeb) {
          // ✅ Web: play from memory
          await player.play(BytesSource(bytes));
          debugPrint("▶️ Audio playing in browser (web).");
          return null;
        } else {
          // ✅ Mobile/Desktop: save file + play
          final dir = await getTemporaryDirectory();
          final file = File("${dir.path}/tts_audio.mp3");
          await file.writeAsBytes(bytes);

          await player.play(DeviceFileSource(file.path));
          debugPrint("💾 Audio file saved at: ${file.path}");
          return file;
        }
      } else {
        debugPrint("❌ Error: ${response.statusCode} - ${response.body}");
        return null;
      }
    } catch (e) {
      debugPrint("⚠️ Exception: $e");
      return null;
    }
  }
}
