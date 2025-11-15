import 'dart:async';
import 'package:speech_to_text/speech_to_text.dart';

class SpeechService {
  final _speech = SpeechToText();
  bool _isInitialized = false;

  Future<bool> _initialize() async {
    if (_isInitialized) return true;
    
    bool available = await _speech.initialize(
      onError: (error) {
        print("Speech recognition error: ${error.errorMsg}");
      },
      onStatus: (status) {
        print("Speech recognition status: $status");
      },
    );
    
    if (available) {
      _isInitialized = true;
    }
    return available;
  }

  Future<String?> listen() async {
    bool available = await _initialize();
    if (!available) {
      print("Speech recognition not available");
      return null;
    }

    final completer = Completer<String?>();
    String? finalText;
    Timer? timeoutTimer;

    await _speech.listen(
      onResult: (val) {
        print("Recognized: ${val.recognizedWords} (final: ${val.finalResult})");
        if (val.finalResult) {
          finalText = val.recognizedWords;
          if (!completer.isCompleted) {
            timeoutTimer?.cancel();
            completer.complete(finalText?.trim());
          }
        } else {
          // Store partial result
          finalText = val.recognizedWords;
        }
      },
      listenFor: const Duration(seconds: 10),
      pauseFor: const Duration(seconds: 3),
      localeId: "en_US",
      cancelOnError: false,
      partialResults: true,
    );

    // Set timeout - if no final result after 8 seconds, use the last partial result
    timeoutTimer = Timer(const Duration(seconds: 8), () {
      if (!completer.isCompleted) {
        print("Timeout reached, using last recognized text: $finalText");
        completer.complete(finalText?.trim());
      }
    });

    // Wait for result
    final result = await completer.future;
    
    // Clean up
    if (timeoutTimer.isActive) {
      timeoutTimer.cancel();
    }
    await _speech.stop();
    await Future.delayed(const Duration(milliseconds: 300));
    
    return result;
  }

  Future<void> stop() async {
    if (_isInitialized) {
      await _speech.stop();
    }
  }

  Future<void> cancel() async {
    if (_isInitialized) {
      await _speech.cancel();
    }
  }
}
