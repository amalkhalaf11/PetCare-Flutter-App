import 'dart:ui';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:pet_care_final1/Link_files/token_manager.dart';
import 'package:pet_care_final1/constants/api_constants.dart';

class VaccineController extends GetxController {
  RxMap<String, bool> vaccines = <String, bool>{}.obs;
  RxBool isLoading = false.obs;

  // Mapping display names to API field names
  static const Map<String, String> vaccineFieldMap = {
    'Feline Panleukopenia Virus': 'feline_panleukopenia_virus',
    'Feline Herpes Virus': 'feline_herpes_virus',
    'Feline Calicivirus': 'feline_calicivirus',
    'Chlamydophila Felis': 'chlamydophila_felis',
    'Feline Leukemia Virus': 'feline_leukemia_virus',
    'Feline Immunodeficiency Virus': 'feline_immunodeficiency_virus',
  };

  String displayNameToField(String displayName) {
    return vaccineFieldMap[displayName] ??
        displayName.toLowerCase().replaceAll(' ', '_');
  }

  Future<void> fetchVaccines(int petId) async {
    isLoading.value = true;

    final token = await TokenManager.getToken();
    if (token == null) {
      print('No access token found!');
      isLoading.value = false;
      return;
    }

    final url =
        Uri.parse('${ApiConstants.baseUrl}/pet/get/vaccinations/$petId');

    try {
      final response = await http.get(url, headers: {
        'Authorization': 'Bearer $token',
      });

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        data.remove('id');

        final Map<String, bool> loadedVaccines = {};
        data.forEach((key, value) {
          loadedVaccines[key] = value == true || value == 1 || value == 'true';
        });

        vaccines.assignAll(loadedVaccines);
      } else {
        print('Failed to load vaccines, status: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching vaccines: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void toggleVaccine(String vaccine) {
    if (vaccines.containsKey(vaccine)) {
      vaccines[vaccine] = !vaccines[vaccine]!;
    }
  }

  Future<void> updateSingleVaccine(int petId, String field, bool value) async {
    isLoading.value = true;

    final token = await TokenManager.getToken();
    if (token == null) {
      isLoading.value = false;
      Get.snackbar(
        'Error',
        'Access token not found!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFD32F2F),
        colorText: const Color(0xFFFFFFFF),
      );
      return;
    }

    final url =
        Uri.parse('${ApiConstants.baseUrl}/pet/update/vaccinations/$petId');

    try {
      var request = http.MultipartRequest('PUT', url);
      request.headers['Authorization'] = 'Bearer $token';
      request.fields[field] = value.toString();

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        Get.snackbar(
          'Success',
          'Vaccine updated successfully.',
          snackPosition: SnackPosition.TOP,
          backgroundColor: const Color(0xFF4CAF50),
          colorText: const Color(0xFFFFFFFF),
        );
      } else {
        Get.snackbar(
          'Update Failed',
          'Could not update vaccine. Please try again.',
          snackPosition: SnackPosition.TOP,
          backgroundColor: const Color(0xFFD32F2F),
          colorText: const Color(0xFFFFFFFF),
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'An error occurred while updating the vaccine: $e',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFD32F2F),
        colorText: const Color(0xFFFFFFFF),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateAllVaccines(int petId) async {
    isLoading.value = true;

    final token = await TokenManager.getToken();
    if (token == null) {
      isLoading.value = false;
      Get.snackbar(
        'Error',
        'Access token not found!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFD32F2F),
        colorText: const Color(0xFFFFFFFF),
      );
      return;
    }

    final url =
        Uri.parse('${ApiConstants.baseUrl}/pet/update/vaccinations/$petId');

    try {
      var request = http.MultipartRequest('PUT', url);
      request.headers['Authorization'] = 'Bearer $token';

      vaccines.forEach((key, value) {
        request.fields[key] = value.toString();
      });

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        Get.snackbar(
          'Success',
          'All vaccines updated successfully.',
          snackPosition: SnackPosition.TOP,
          backgroundColor: const Color(0xFF4CAF50),
          colorText: const Color(0xFFFFFFFF),
        );
      } else {
        Get.snackbar(
          'Update Failed',
          'Could not update all vaccines. Please try again.',
          snackPosition: SnackPosition.TOP,
          backgroundColor: const Color(0xFFD32F2F),
          colorText: const Color(0xFFFFFFFF),
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'An error occurred while updating vaccines: $e',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFD32F2F),
        colorText: const Color(0xFFFFFFFF),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
