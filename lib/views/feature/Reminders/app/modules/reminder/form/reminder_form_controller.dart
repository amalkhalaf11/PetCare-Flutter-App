import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../models/pet.dart';
import '../../../services/notification_service.dart';

class ReminderFormController extends GetxController {
  var time = DateTime.now().obs;
  var isEditMode = false.obs;
  var selectedDays = <int>[].obs;
  var selectedPetIds = <int>[].obs;
  var pets = <Pet>[].obs;

  TextEditingController labelController = TextEditingController();
  int? editingIndex;

  final String prefsKey = 'selectedPetIds';

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments ?? {};
    isEditMode.value = args['mode'] == 'edit';
    editingIndex = args['index'];

    if (args['label'] != null) {
      labelController.text = args['label'];
    }

    if (isEditMode.value && args['time'] != null && args['time'] is String) {
      try {
        String rawTime = args['time'];
        rawTime = rawTime.replaceAll(RegExp(r'[^\x00-\x7F]+'), '').trim();
        final formats = [
          DateFormat.jm(),
          DateFormat.Hm(),
          DateFormat('h:mm a'),
        ];

        DateTime? parsed;
        for (var format in formats) {
          try {
            parsed = format.parseStrict(rawTime);
            break;
          } catch (_) {}
        }

        if (parsed != null) {
          final now = DateTime.now();
          time.value = DateTime(now.year, now.month, now.day, parsed.hour, parsed.minute);
        }
      } catch (e) {
        print("error parsing time: $e");
      }
    }

    if (!isEditMode.value) {
      time.value = DateTime.now();
    }

    if (args['days'] != null && args['days'] is List) {
      selectedDays.assignAll(List<int>.from(args['days']));
    }

    pets.assignAll([
      Pet(id: 1, name: 'Dodi', image: 'assets/images/caaaaat.jpg'),
      Pet(id: 2, name: 'Camila', image: 'assets/images/caaat2.jpg'),
    ]);

    loadSelectedPets();
  }

  void toggleDay(int index) {
    if (selectedDays.contains(index)) {
      selectedDays.remove(index);
    } else {
      selectedDays.add(index);
    }
  }

  void togglePetSelection(int id) {
    if (selectedPetIds.contains(id)) {
      selectedPetIds.remove(id);
    } else {
      selectedPetIds.add(id);
    }
    saveSelectedPets();
  }


Future<void> saveReminder() async {
  final name = labelController.text.trim();
  final formattedTime = DateFormat.jm().format(time.value);

  if (name.isEmpty) {
    Get.snackbar("خطأ", "يرجى إدخال التسمية");
    return;
  }

  final result = {
    'name': name,
    'time': formattedTime,
    'days': selectedDays.toList(),
    'petIds': selectedPetIds.toList(),
  };

  if (isEditMode.value && editingIndex != null) {
    result['index'] = editingIndex!;
  }

  // ✅ جدولة الإشعار
  NotificationService.scheduleNotification(
    id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
    title: 'Reminder',
    body: 'Your pet has a reminder for "$name"',
    scheduledDate: time.value,
  );

  // ✅ حفظ التنبيه بالذاكرة المحلية
  final prefs = await SharedPreferences.getInstance();
  final storedReminders = prefs.getStringList('reminders') ?? [];

  storedReminders.add(result.toString()); // تخزين كـ String
  await prefs.setStringList('reminders', storedReminders);

  Get.back(result: result);
}

  // void saveReminder() {
  //   final name = labelController.text.trim();
  //   final formattedTime = DateFormat.jm().format(time.value);

  //   if (name.isEmpty) {
  //     Get.snackbar("خطأ", "يرجى إدخال التسمية");
  //     return;
  //   }

  //   final result = {
  //     'name': name,
  //     'time': formattedTime,
  //     'days': selectedDays.toList(),
  //     'petIds': selectedPetIds.toList(),
  //   };

  //   if (isEditMode.value && editingIndex != null) {
  //     result['index'] = editingIndex!;
  //   }

  //   // ✅ جدولة الإشعار
  //   NotificationService.scheduleNotification(
  //     id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
  //     title: 'Reminder',
  //     body: 'Your pet has a reminder for "$name"',
  //     scheduledDate: time.value,
  //   );

  //   Get.back(result: result);
  // }

  Future<void> saveSelectedPets() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        prefsKey, selectedPetIds.map((e) => e.toString()).toList());
  }

  Future<void> loadSelectedPets() async {
    final prefs = await SharedPreferences.getInstance();
    final storedIds = prefs.getStringList(prefsKey);
    if (storedIds != null) {
      selectedPetIds.assignAll(storedIds.map(int.parse).toList());
    }
  }
}
