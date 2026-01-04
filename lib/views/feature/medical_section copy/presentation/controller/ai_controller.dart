import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:pet_care_final1/core/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AIController extends GetxController {
  var selectedPet = ''.obs;
  var messages = <Widget>[].obs;
  File? selectedImage;
  final TextEditingController messageController = TextEditingController();
  final String baseUrl = ApiConstants.baseUrl;
  final picker = ImagePicker();
  final String chatKey = 'chat_history';

  @override
  void onInit() {
    super.onInit();
    loadSavedMessages();
  }

  void selectPet(String pet) {
    selectedPet.value = pet;
  }

  Future<void> pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      selectedImage = File(picked.path);
      update();
    }
  }

  void addUserMessageText(String text) {
    messages.add(_userText(text));
    _saveToStorage('user', 'text', text);
  }

  void addUserMessageImage(File image) {
    messages.add(_userImage(image));
    _saveToStorage('user', 'image', image.path);
  }

  void addBotResponse(String text) {
    messages.add(_botText(text));
    _saveToStorage('bot', 'text', text);
  }

  Widget _userText(String text) => Align(
        alignment: Alignment.centerRight,
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(text),
        ),
      );

  Widget _botText(String text) => Align(
        alignment: Alignment.centerLeft,
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(text),
              SizedBox(height: 4),
              Text(
                "This is an AI response",
                style: TextStyle(fontSize: 10, fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      );

  Widget _userImage(File file) => Align(
        alignment: Alignment.centerRight,
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          child: Image.file(file, width: 120),
        ),
      );

  Future<void> sendRequest() async {
    if (selectedPet.isEmpty) {
      Get.snackbar(
        "اختر نوع الحيوان",
        "الرجاء اختيار قط أو كلب قبل إرسال الطلب.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orangeAccent,
        colorText: Colors.white,
      );
      return;
    }

    try {
      final endpoint = '$baseUrl/ai/${selectedPet.value.toLowerCase()}';

      // --- إرسال نص ---
      if (messageController.text.isNotEmpty) {
        String msg = messageController.text;
        addUserMessageText(msg);
        messageController.clear();

        final response = await http.post(
          Uri.parse(endpoint),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({"message": msg}),
        );

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);

          String diagnosis = data['diagnosis'];

          // التعامل مع confidence سواء String أو num
          String confidence = '';
          var confData = data['confidence'];
          if (confData is num) {
            confidence = confData.toStringAsFixed(2);
          } else if (confData is String) {
            confidence = confData.replaceAll('%', '');
          }

          List<dynamic> tips = data['tips'] ?? [];
          List<dynamic> symptoms = data['common_symptoms'] ?? [];
          List<dynamic> causes = data['possible_causes'] ?? [];

          // التعامل مع top_3_predictions سواء كانت String أو List
          dynamic predictionsData = data['top_3_predictions'];
          String predictions = '';
          if (predictionsData != null) {
            if (predictionsData is List) {
              predictions = predictionsData.join('\n');
            } else if (predictionsData is String) {
              predictions = predictionsData;
            }
          }

          String result = '''
📋 Diagnosis: $diagnosis
📊 Confidence: $confidence%

💡 Tips:
- ${tips.join('\n- ')}

🩺 Common Symptoms:
- ${symptoms.join('\n- ')}

🦠 Possible Causes:
- ${causes.join('\n- ')}

🧠 Top Predictions:
$predictions
''';
          addBotResponse(result);
        } else {
          Get.snackbar("فشل", "فشل الاتصال بالسيرفر.",
              backgroundColor: Colors.redAccent, colorText: Colors.white);
        }
      }

      // --- إرسال صورة ---
      if (selectedImage != null && selectedImage!.existsSync()) {
        addUserMessageImage(selectedImage!);
        final imagePath = selectedImage!.path;

        var request = http.MultipartRequest(
          'POST',
          Uri.parse('$baseUrl/ai/vision/${selectedPet.value.toLowerCase()}'),
        );
        request.files
            .add(await http.MultipartFile.fromPath('photo', imagePath));

        selectedImage = null;
        update();

        var response = await request.send();

        if (response.statusCode == 200) {
          final responseData = await response.stream.bytesToString();
          final List<dynamic> data = jsonDecode(responseData);

          String result = data.map((e) {
            String diag = e['diagnosis'];
            String conf = (e['confidence'] as num).toStringAsFixed(2);
            return "Diagnosis: $diag\nConfidence: $conf%";
          }).join('\n\n');

          addBotResponse("📷 Image Analysis Results:\n\n$result");
        } else {
          Get.snackbar("فشل", "فشل رفع الصورة للسيرفر.",
              backgroundColor: Colors.redAccent, colorText: Colors.white);
        }
      }
    } catch (e) {
      Get.snackbar(
        "خطأ",
        "حدث خطأ: $e",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }

  Future<void> _saveToStorage(
      String sender, String type, String content) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> chat = prefs.getStringList(chatKey) ?? [];

    Map<String, String> message = {
      'sender': sender,
      'type': type,
      'content': content,
    };

    chat.add(jsonEncode(message));
    await prefs.setStringList(chatKey, chat);
  }

  Future<void> loadSavedMessages() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? saved = prefs.getStringList(chatKey);

    if (saved != null) {
      for (var item in saved) {
        var data = jsonDecode(item);
        if (data['type'] == 'text' && data['sender'] == 'user') {
          messages.add(_userText(data['content']));
        } else if (data['type'] == 'text' && data['sender'] == 'bot') {
          messages.add(_botText(data['content']));
        } else if (data['type'] == 'image') {
          messages.add(_userImage(File(data['content'])));
        }
      }
    }
  }

  Future<void> clearChat() async {
    final prefs = await SharedPreferences.getInstance();
    messages.clear();
    await prefs.remove(chatKey);
  }
}


