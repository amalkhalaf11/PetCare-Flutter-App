
import 'package:flutter/material.dart';

class LanguageSetting extends StatefulWidget {
  const LanguageSetting({super.key});

  @override
  State<LanguageSetting> createState() => _LanguageSettingsState();
}

class _LanguageSettingsState extends State<LanguageSetting> {
  String? _selectedLanguage; // تغيير إلى nullable

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('            Language'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 50),
            const Text(
              "Select a language",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                //fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 30),
            _buildCustomRadio(
              title: 'English',
              value: 'English',
            ),
            const SizedBox(height: 20),
            _buildCustomRadio(
              title: 'Arabic',
              value: 'Arabic',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomRadio({required String title, required String value}) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedLanguage = _selectedLanguage == value ? null : value;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 0),
        padding: const EdgeInsets.all(9),
        child: Row(
          children: [
            Transform.scale(
              scale: 1.7,
              child: Radio<String?>(
                value: value,
                groupValue: _selectedLanguage,
                activeColor: const Color.fromARGB(255, 53, 105, 116),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedLanguage = newValue;
                  });
                },
              ),
            ),
            const SizedBox(width: 15),
            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
              ),
            ),
          ],
        ),
      ),
    );
  }
}