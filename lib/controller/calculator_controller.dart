import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:math_expressions/math_expressions.dart';
import 'package:ai_calculator_app/services/gemini_services.dart';
import 'package:permission_handler/permission_handler.dart';
import '../services/speech_service.dart';
import '../services/tts_service.dart';

class CalculatorController extends GetxController {
  var userInput = ''.obs;
  var result = ''.obs;
  

  final gemini = GeminiService();
  final speech = SpeechService();
  final tts = TtsService();




//   Buttons list including AskAI in last row
  final List<String> buttons = [
    'C', 'DEL', '%', '/',
    '7', '8', '9', '*',
    '4', '5', '6', '-',
    '1', '2', '3', '+',
    '0', '.', '=', 'AskAI' // Ask AI last column
  ];


 // Button colors
  Color getButtonColor(String text) {
    if (text == 'C' || text == 'DEL') return Colors.redAccent;
    if (text == '=' ||
        text == '/' ||
        text == '*' ||
        text == '-' ||
        text == '+' ||
        text == '%') {
      return Colors.deepPurple;
    }
    return Colors.grey[850]!;
  }


  void onButtonPressed(String text) {
    if (text == 'C') {
      userInput.value = '';
      result.value = '';
    } else if (text == 'DEL') {
  if (userInput.value.isNotEmpty) {
    userInput.value = userInput.value.substring(0, userInput.value.length - 1);
  }
    } else if (text == '=') {
      calculate();
    } else {
      userInput.value += text;
    }
  }

  void calculate() {
    try {
      String finalInput =
          userInput.value.replaceAll('×', '*').replaceAll('÷', '/');
      Parser p = Parser();
      Expression exp = p.parse(finalInput);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      result.value = eval.toString();
    } catch (e) {
      result.value = 'Error';
    }
  }

  /// Voice → Gemini → Buttons → Result → Speak

Future<void> askAI() async {
  // ✅ Microphone permission check - FIXED: Check if NOT granted
  var status = await Permission.microphone.status;
  if (!status.isGranted) {
    status = await Permission.microphone.request();
    if (!status.isGranted) {
      result.value = "Microphone permission denied";
      return;
    }
  }

  result.value = "Listening...";
  final voice = await speech.listen();

  print("Voice input: $voice"); // debug

  if (voice == null || voice.isEmpty) {
    result.value = "Voice not recognized. Try again.";
    return;
  }

  result.value = "Thinking...";
  final expression = await gemini.parseExpression(voice);

  print("Parsed expression: $expression"); // debug

  if (expression.isEmpty) {
    result.value = "Could not understand";
    return;
  }

  // Simulate button presses
  userInput.value = '';
  for (var char in expression.split('')) {
    onButtonPressed(char);
    await Future.delayed(const Duration(milliseconds: 200));
  }

  onButtonPressed('=');
  await tts.speak("The answer is ${result.value}");
}
}