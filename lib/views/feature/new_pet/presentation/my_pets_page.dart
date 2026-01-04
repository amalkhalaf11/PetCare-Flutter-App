///
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/controller/new_pet_controller.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/pet_profile_page.dart';

class MyPetsPage extends StatelessWidget {
  final PetController petController = Get.find();

  MyPetsPage({super.key});

  ImageProvider getPetImage(pet) {
    if (pet.photo != null && pet.photo!.isNotEmpty) {
      final imageUrl =
          '${pet.photo}?t=${DateTime.now().millisecondsSinceEpoch}';
      return CachedNetworkImageProvider(imageUrl);
    }

    switch (pet.type?.toLowerCase()) {
      case 'cat':
        return const AssetImage('assets/images/defult_cat.jpeg');
      case 'dog':
        return const AssetImage('assets/images/defult_dog.jpg');
      default:
        return const AssetImage('assets/images/defult_pet.png');
    }
  }

  void _showDeleteDialog(BuildContext context, pet) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Deletion'),
        content: Text('Are you sure you want to delete ${pet.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await petController.deletePet(pet);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (petController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (petController.errorMessage.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  petController.errorMessage.value,
                  style: const TextStyle(fontSize: 18, color: Colors.red),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: petController.fetchPets,
                  child: const Text("Retry"),
                ),
              ],
            ),
          );
        }

        if (petController.pets.isEmpty) {
          return RefreshIndicator(
            onRefresh: petController.fetchPets,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: const [Padding(
                padding: EdgeInsets.only(top: 100),
                child: Center(child: Text('No pets found.')),
              )],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: petController.fetchPets,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: petController.pets.length,
            itemBuilder: (context, index) {
              final pet = petController.pets[index];

              return GestureDetector(
                onTap: () async {
                  await Get.to(() => PetProfilePage(petId: pet.id!));
                  await petController.fetchPets();
                },
                onLongPress: () {
                  _showDeleteDialog(context, pet);
                },
                child: Card(
                  color: Colors.transparent,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 12),
                    child: Row(
                      children: [
                        CircleAvatar(
                          key: ValueKey(pet.photo),
                          backgroundImage: getPetImage(pet),
                          backgroundColor: Colors.grey[300],
                          radius: 35,
                        ),
                        const SizedBox(width: 30),
                        Expanded(
                          child: Text(
                            pet.name ?? '',
                            style: const TextStyle(
                              fontFamily: 'Quicksand',
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const Icon(Icons.chevron_right),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
