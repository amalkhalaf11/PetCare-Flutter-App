///
import 'dart:io';
import 'package:get/get.dart';
import 'package:path/path.dart' as path;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pet_care_final1/routes/app_pages.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/controller/PetService.dart';
import 'package:pet_care_final1/views/feature/new_pet/presentation/model/new_pet_model.dart';

class PetProfilePage extends StatefulWidget {
  final int petId;

  const PetProfilePage({super.key, required this.petId});

  @override
  State<PetProfilePage> createState() => _PetProfilePageState();
}

class _PetProfilePageState extends State<PetProfilePage> {
  Pet? pet;
  bool isLoading = true;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadPet();
  }

  Future<void> _loadPet() async {
    try {
      final fetchedPet = await PetService().getPetById(widget.petId);
      setState(() {
        pet = fetchedPet;
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Error fetching pet: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  String _calculateAge(String? birthDateStr) {
    if (birthDateStr == null) return 'Unknown';
    try {
      final birthDate = DateTime.parse(birthDateStr);
      final now = DateTime.now();
      final diff = now.difference(birthDate);
      final years = diff.inDays ~/ 365;
      final months = (diff.inDays % 365) ~/ 30;

      if (years > 0) {
        return "$years year${years > 1 ? 's' : ''} ${months > 0 ? '$months mo' : ''}";
      } else {
        return "$months month${months > 1 ? 's' : ''}";
      }
    } catch (_) {
      return 'Invalid date';
    }
  }

  Future<void> _updatePetPhoto() async {
    if (pet == null) return;

    final source = await showDialog<ImageSource>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Choose Image Source"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Camera"),
              onTap: () {
                Navigator.pop(context, ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text("Gallery"),
              onTap: () {
                Navigator.pop(context, ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );

    if (source == null) return;

    try {
      final pickedFile =
          await _picker.pickImage(source: source, imageQuality: 70);
      if (pickedFile == null) return;

      // نسخ الصورة إلى مجلد التطبيق (اختياري)
      final appDir = await getApplicationDocumentsDirectory();
      final fileName = path.basename(pickedFile.path);
      final savedImagePath = '${appDir.path}/$fileName';
      final savedImage = await File(pickedFile.path).copy(savedImagePath);

      // رفع الصورة وتحديث بيانات البت من السيرفر مع استلام بيانات pet الجديدة
      final updatedPet =
          await PetService().updatePetPhoto(pet!.id!, savedImage.path);

      setState(() {
        pet = updatedPet;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Photo updated successfully'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(16),
        ),
      );
    } catch (e) {
      print("Error updating photo: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to update photo'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(16),
        ),
      );
    }
  }

  Future<void> _editBreed() async {
    final controller = TextEditingController(text: pet?.breed ?? '');
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Breed'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Enter breed'),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _updatePetField('breed', controller.text.trim());
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _editGender() async {
    String? selectedGender = pet?.gender ?? 'male';
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Gender'),
        content: StatefulBuilder(
          builder: (context, setState) => DropdownButton<String>(
            value: selectedGender,
            isExpanded: true,
            items: ['male', 'female', 'other']
                .map((g) => DropdownMenuItem(
                      value: g,
                      child: Text(g[0].toUpperCase() + g.substring(1)),
                    ))
                .toList(),
            onChanged: (val) {
              setState(() {
                selectedGender = val;
              });
            },
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              if (selectedGender != null) {
                Navigator.pop(context);
                _updatePetField('gender', selectedGender!);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _editBirthDate() async {
    DateTime initialDate = pet?.birthDate != null
        ? DateTime.tryParse(pet!.birthDate!) ?? DateTime.now()
        : DateTime.now();

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      String formatted =
          "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      _updatePetField('birth_date', formatted);
    }
  }

  Future<void> _updatePetField(String field, String newValue) async {
    if (pet == null) return;
    Pet updatedPet = pet!.copyWith(
      name: pet!.name,
      breed: field == 'breed' ? newValue : pet!.breed,
      gender: field == 'gender' ? newValue : pet!.gender,
      birthDate: field == 'birth_date' ? newValue : pet!.birthDate,
      type: pet!.type,
      photo: pet!.photo,
    );

    try {
      await PetService().updatePetInfoFull(pet!.id!, updatedPet);
      setState(() {
        pet = updatedPet;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$field updated successfully'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update $field'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (pet == null) {
      return const Scaffold(
        body: Center(child: Text('Pet not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("${pet!.name}'s Profile",
            style: const TextStyle(fontFamily: 'Quicksand')),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  height: 200,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF9E9B2),
                    borderRadius:
                        BorderRadius.vertical(bottom: Radius.circular(40)),
                  ),
                ),
                Positioned(
                  top: 90,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: GestureDetector(
                      onTap: _updatePetPhoto,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 500),
                        switchInCurve: Curves.easeIn,
                        switchOutCurve: Curves.easeOut,
                        child: CircleAvatar(
                          key: ValueKey<String>(pet!.photo ?? 'no_photo'),
                          radius: 100,
                          backgroundImage: pet!.photo != null
                              ? (pet!.photo!.startsWith('http')
                                  ? NetworkImage(pet!.photo!)
                                  : FileImage(File(pet!.photo!))
                                      as ImageProvider)
                              : null,
                          backgroundColor: Colors.grey[300],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 120),
            Text(pet!.name ?? '',
                style: const TextStyle(fontSize: 22, fontFamily: 'Quicksand')),
            const SizedBox(height: 30),
            _buildProfileItem(Icons.pets, "Breed", pet!.breed ?? '',
                onEdit: _editBreed),
            _buildProfileItem(Icons.female, "Gender", pet!.gender ?? '',
                onEdit: _editGender),
            _buildProfileItem(
                Icons.calendar_today, "Age", _calculateAge(pet!.birthDate),
                onEdit: _editBirthDate),
            const SizedBox(height: 30),
            ListTile(
              leading: const Icon(Icons.vaccines),
              title: const Text("Vaccinations",
                  style: TextStyle(fontFamily: 'Quicksand')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // Navigate to vaccinations
                if (pet?.id != null) {
                  Get.toNamed(Routes.VACCINEPAGE, arguments: pet!.id);
                } else {
                  Get.snackbar("Error", "Pet ID is missing");
                }
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String label, String value,
      {VoidCallback? onEdit}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.black),
          const SizedBox(width: 10),
          Text(label,
              style: const TextStyle(fontSize: 16, fontFamily: 'Quicksand')),
          const Spacer(),
          Text(value,
              style: const TextStyle(fontSize: 16, fontFamily: 'Quicksand')),
          if (onEdit != null) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onEdit,
              child: const Icon(Icons.edit, size: 20, color: Colors.grey),
            ),
          ]
        ],
      ),
    );
  }
}
