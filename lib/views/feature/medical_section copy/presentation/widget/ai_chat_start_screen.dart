import 'package:flutter/material.dart';
import 'ai_chat_screen.dart';
import 'package:get/get.dart';

class AIChatStartScreen extends StatelessWidget {
  const AIChatStartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: Image.asset(
                        'assets/images/back.jpg',
                        width: 24,
                        height: 24,
                      ),
                    ),
                  ),
                  const Text('AI Chat',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                ],
              ),
              const SizedBox(height: 150),
              Image.asset('assets/images/chat.png', width: 150),
              const SizedBox(height: 80),
              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => AIChatScreen()),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.blue),
                  shape: StadiumBorder(),
                  padding: EdgeInsets.symmetric(horizontal: 55, vertical: 14),
                ),
                child: const Text("Get Started",
                    style: TextStyle(
                      fontFamily: 'Quicksand',
                      fontSize: 17,
                      color: Colors.blue,
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
