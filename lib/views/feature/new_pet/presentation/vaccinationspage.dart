import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/controller/vaccinecontroller.dart';

class VaccinePage extends StatelessWidget {
  final VaccineController vaccineController = Get.put(VaccineController());
  final int petId;

  VaccinePage({super.key, required this.petId});

  @override
  Widget build(BuildContext context) {
    // Load data when widget builds
    vaccineController.fetchVaccines(petId);

    return Scaffold(
      appBar: AppBar(
        title: const Text('             Vaccinations               '),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/backgroundcatstep.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // نستخدم Expanded عشان نسمح للقائمة تاخذ أكبر مساحة ممكنة
              Expanded(
                child: Obx(() => ListView(
                      children: vaccineController.vaccines.keys.map((vaccine) {
                        return CustomCheckbox(
                          title: vaccine,
                          value: vaccineController.vaccines[vaccine]!,
                          onChanged: (value) {
                            // فقط نحدث القيمة محليًا بدون إرسال فوري
                            vaccineController.vaccines[vaccine] = value ?? false;
                          },
                        );
                      }).toList(),
                    )),
              ),

              const SizedBox(height: 20),

              // زر حفظ التغييرات مع Loader أثناء الإرسال
              Obx(() => vaccineController.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          vaccineController.updateAllVaccines(petId);
                        },
                        child: const Text("Save All Changes"),
                      ),
                    )),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom Checkbox Widget
class CustomCheckbox extends StatelessWidget {
  final String title;
  final bool value;
  final Function(bool?) onChanged;

  const CustomCheckbox({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // عشان النص يلف صح
        children: [
          Transform.scale(
            scale: 1.6, // تكبير الـ checkbox
            child: Checkbox(
              value: value,
              onChanged: onChanged,
              activeColor: const Color.fromARGB(255, 53, 105, 116),
              checkColor: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Expanded( // ✅ النص ياخد كامل المساحة ويلف على أسطر
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.black,
              ),
              softWrap: true,       // يسمح بلف الأسطر
              maxLines: null,       // عدد لا نهائي من الأسطر
            ),
          ),
        ],
      ),
    );
  }
}


