import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  final _model = GenerativeModel(
    model: 'gemini-2.0-flash',
    apiKey: 'AIzaSyAa7ECrIaksGKWPspA_myUcCe4nnSPdons', // replace with your key
  );

  Future<String> parseExpression(String command) async {
    final prompt = """
You are a calculator assistant.
Convert this spoken sentence into a valid mathematical expression.
Example:
"twenty plus five" → "20+5"
"100 divide by 5" → "100/5"
"15 times 2" → "15*2"
Respond only with the pure expression.
User said: "$command"
""";

    final response = await _model.generateContent([Content.text(prompt)]);
    return response.text?.trim() ?? '';
  }
}
