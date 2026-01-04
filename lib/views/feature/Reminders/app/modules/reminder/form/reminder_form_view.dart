import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter_time_picker_spinner/flutter_time_picker_spinner.dart';
import 'reminder_form_controller.dart';

class ReminderFormView extends StatelessWidget {
  final controller = Get.put(ReminderFormController());

  ReminderFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: AppBar(
            centerTitle: true,
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: Image.asset('assets/icons/back.jpg', width: 24, height: 24),
              onPressed: () => Get.back(),
            ),
            title: Obx(() => Text(
              controller.isEditMode.value ? 'Edit alarm' : 'Add alarm',
              style: const TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 20,
                color: Colors.black,
              ),
            )),
            actions: [
              IconButton(
                icon: Image.asset('assets/icons/check.png', width: 24, height: 24),
                 onPressed: () {
      final name = controller.labelController.text.trim();

      // ✅ تحقق من أن الحقل ليس فارغاً
      if (name.isEmpty) {
        Get.snackbar(
          'Missing Label',
          'Please enter a label before saving.',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Color.fromARGB(255, 53, 105, 116),
          colorText: Color.fromARGB(255, 250, 227, 156),
          margin: const EdgeInsets.all(12),
        );
        return;
      }

      final time = DateFormat.jm().format(controller.time.value);

      final result = {
        'name': name,
        'time': time,
        'days': controller.selectedDays.toList(),
        'petIds': controller.selectedPetIds.toList(),
      };

      if (controller.isEditMode.value) {
        result['index'] = Get.arguments['index'];
      }

      Get.back(result: result);
    },
              )
            ],
          ),
        ),
      ),
      body: Obx(() => Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const SizedBox(height: 20),

            // ✅ Time Picker Spinner (مطابق للصورة)
      Padding(
  padding: const EdgeInsets.symmetric(horizontal: 10.0),
  child: Stack(
    alignment: Alignment.center,
    children: [
      // ✅ خلفية الوقت المختار
      Container(
        height: 40,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 223, 238, 243),
          borderRadius: BorderRadius.circular(11),
        ),
      ),

      // ✅ النقطتين ":" بين الساعة والدقيقة
      Positioned(
        left: MediaQuery.of(Get.context!).size.width / 3 - 10,
        child: const Text(
          ':',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),

      // ✅ Time Picker Spinner
      TimePickerSpinner(
        is24HourMode: false,
        time: controller.time.value,
        normalTextStyle: const TextStyle(
          fontSize: 16,
          color: Colors.black,
          fontWeight: FontWeight.w300
        ),
        highlightedTextStyle: const TextStyle(
          fontSize: 16,
          color: Colors.black,
          fontWeight: FontWeight.w300
        ),
        spacing: 65, // 🔹 زوّد القيمة هون لتكبير المسافة بين الأعمدة
        itemHeight: 40,
        isForce2Digits: true,
        minutesInterval: 1,
        onTimeChange: (newTime) {
          final now = DateTime.now();
          controller.time.value = DateTime(
            now.year,
            now.month,
            now.day,
            newTime.hour,
            newTime.minute,
          );
        },
      ),
    ],
  ),
),




            const SizedBox(height: 50),

            // 🔹 Label
            Row(
              children: [
                const Text("Label", style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400,color: Colors.black )),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: controller.labelController,
                    decoration: const InputDecoration(
                      border: UnderlineInputBorder(),
                      hintText: 'Enter label',
                      hintStyle:  TextStyle(color: Colors.grey),
                       isDense: true, // ✅ تقليل ارتفاع TextField
         // contentPadding: EdgeInsets.only(bottom: 8), // ✅ رفع النص للأسفل ليقرب من الخط
        
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // 🔹 Repeat Days
          const Text(
  "Repeat",
  style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400,color: Colors.black )
),
const SizedBox(height: 12),
Obx(() => Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly, // توزيع متساوٍ
  children: List.generate(7, (index) {
    final dayNames = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    final isSelected = controller.selectedDays.contains(index);

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? const Color(0xFF356974) : Colors.grey[300],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => controller.toggleDay(index),
        child: Center(
          child: Text(
            dayNames[index],
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: FontWeight.w300,
              fontSize: 19,
            ),
          ),
        ),
      ),
    );
  }),
)),



            const SizedBox(height: 30),

            // 🔹 Select Pets
           const Text(
  "Choose Pets",
  style: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: Colors.black,
  ),
),
const SizedBox(height: 12),

Obx(() => Column(
  children: controller.pets.map((pet) {
    final isSelected = controller.selectedPetIds.contains(pet.id);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9.0), // ✅ مسافة بين العناصر
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 10.0), // ✅ مسافة بين الصورة والمحتوى
        leading: CircleAvatar(
          radius: 29,
          backgroundImage: AssetImage(pet.image ?? ''),
        ),
        title: Text(
          pet.name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w400,
          ),
        ),
        trailing: Transform.scale(
          scale: 1.6,
          child: Checkbox(
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(3),
  ),
  
  side: const BorderSide(width: 1.5),
  value: isSelected,
  onChanged: (_) => controller.togglePetSelection(pet.id),
  activeColor: Colors.green
   // ✅ لون تعبئة المربع عند التحديد
),

        ),
      ),
    );
  }).toList(),
)),


          ],
        ),
      )),
    );
  }
}
