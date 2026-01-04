import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/models/doctor.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/controller/veterinarians_controller.dart';
import 'package:pet_care_final1/views/feature/medical_section%20copy/presentation/doctor_profile_screen.dart';

class VeterinariansScreen extends StatelessWidget {
  final VeterinariansController vetController = Get.put(VeterinariansController());

  VeterinariansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Stack(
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
                  const Text(
                    'Veterinarians',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (vetController.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (vetController.errorMessage.isNotEmpty) {
                return Center(child: Text(vetController.errorMessage.value));
              }

              final List<Doctor> doctors = vetController.doctors;

              if (doctors.isEmpty) {
                return const Center(child: Text("there are no doctors currently"));
              }

              return ListView.builder(
                itemCount: doctors.length,
                itemBuilder: (context, index) {
                  final doctor = doctors[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: doctor.photo != null
                            ? NetworkImage(doctor.photo!)
                            : const AssetImage("assets/images/default_doctor.png") as ImageProvider,
                      ),
                      title: Text(doctor.name),
                      subtitle: Text(
                        doctor.details.isNotEmpty ? doctor.details : "no detail",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Text("${doctor.experience} year"),
                      onTap: () {
                        // نرسل doctorId لصفحة البروفايل
                        Get.to(() => DoctorProfileScreen(doctorId: doctor.id));
                      },
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}



