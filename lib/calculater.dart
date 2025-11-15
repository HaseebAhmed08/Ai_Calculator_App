
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ai_calculator_app/controller/calculator_controller.dart';

class CalculatorScreen extends StatelessWidget {
  final controller = Get.put(CalculatorController());


  CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("C A L C U L A T O R",
            style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 30)),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          // Display Area
          Expanded(
            flex: 2,
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Obx(() => Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        reverse: true,
                        child: Text(
                          controller.userInput.value,
                          style:
                              const TextStyle(fontSize: 32, color: Colors.white70),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis, // overflow handle
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        controller.result.value,
                        style:
                            const TextStyle(fontSize: 48, color: Colors.white),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  )),
            ),
          ),

          // Buttons Grid
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(10),
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.buttons.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  String buttonText = controller.buttons[index];
                  return ElevatedButton(
                    
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonText == 'AskAI'
                          ? Colors.green
                          : controller.getButtonColor(buttonText),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.all(20),
                    ),
                    onPressed: () {
                      if (buttonText == 'AskAI') {
                        controller.askAI(); // AI button
                      } else {
                        controller.onButtonPressed(buttonText); // normal button
                      }
                    },
                    child: Text(
                      buttonText == 'AskAI' ? 'Ask AI' : buttonText,
                      style:
                          const TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

 
}
