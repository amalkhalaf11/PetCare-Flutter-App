import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:pet_care_final1/Link_files/token_manager.dart';
import 'package:pet_care_final1/constants/api_constants.dart';
import '../model/new_pet_model.dart';

class PetService {
  final String baseUrl = ApiConstants.baseUrl;

  // ✅ دالة موحدة لجلب التوكن
  Future<String> _getTokenOrThrow() async {
    final token = await TokenManager.getToken();
    if (token == null) throw Exception("Token not found");
    return token;
  }

  // ✅ إضافة حيوان جديد
Future<Pet> addPet(Pet pet) async {
  final token = await _getTokenOrThrow();
  final url = Uri.parse('$baseUrl/pet/add');

  final request = http.MultipartRequest('POST', url)
    ..headers['Authorization'] = 'Bearer $token'
    ..headers['Accept'] = "application/json"
    ..fields['name'] = pet.name ?? ''
    ..fields['gender'] = pet.gender?.toLowerCase() ?? ''
    ..fields['birth_date'] = pet.birthDate ?? ''
    ..fields['breed'] = pet.breed ?? ''
    ..fields['type'] = pet.type?.toLowerCase() ?? '';

  // مبدئيًا لا ترفع صورة هون
  final response = await request.send();

  if (response.statusCode == 201) {
    final responseBody = await response.stream.bytesToString();
    final decoded = jsonDecode(responseBody);
    final createdPet = Pet.fromJson(decoded);

    // ✅ بعد الإضافة، ارفع الصورة إذا موجودة
    if (pet.photo != null && pet.photo!.isNotEmpty) {
      final updatedPet = await updatePetPhoto(createdPet.id!, pet.photo!);
      return updatedPet;
    }

    return createdPet;
  } else {
    final error = await response.stream.bytesToString();
    throw Exception(
        'Failed to add pet. Status: ${response.statusCode}, Body: $error');
  }
}


  // ✅ تعديل صورة الحيوان
  Future<Pet> updatePetPhoto(int petId, String photoPath) async {
  final token = await _getTokenOrThrow();
  final url = Uri.parse('$baseUrl/pet/update_photo/$petId');

  final request = http.MultipartRequest('PUT', url)
    ..headers['Authorization'] = 'Bearer $token';

  if (photoPath.isEmpty || !File(photoPath).existsSync()) {
    throw Exception("Invalid or missing photo file path");
  }

  request.files.add(await http.MultipartFile.fromPath('photo', photoPath));

  final response = await request.send();
  final responseBody = await response.stream.bytesToString();

  if (response.statusCode == 200) {
    final decoded = jsonDecode(responseBody);

    // ✅ تأكد إن رابط الصورة كامل
    if (decoded['photo'] != null &&
        !decoded['photo'].toString().startsWith('http')) {
      decoded['photo'] = '$baseUrl${decoded['photo']}';
    }

    return Pet.fromJson(decoded);
  } else {
    throw Exception("Failed to update photo: $responseBody");
  }
}





  

  // ✅ جلب حيوان أليف واحد حسب ID
  Future<Pet> getPetById(int id) async {
    final url = Uri.parse('$baseUrl/pet/get/$id');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);

      if (decoded['photo'] != null &&
          !decoded['photo'].toString().startsWith('http')) {
        decoded['photo'] = '$baseUrl${decoded['photo']}';
      }

      return Pet.fromJson(decoded);
    } else {
      throw Exception("Failed to load pet with ID $id");
    }
  }

  // ✅ جلب جميع حيوانات المستخدم
  Future<List<Pet>> fetchUserPets() async {
    final token = await _getTokenOrThrow();

    final response = await http.get(
      Uri.parse('$baseUrl/pet/get_user_pets'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);

      for (var item in jsonList) {
        if (item['photo'] != null &&
            !item['photo'].toString().startsWith('http')) {
          item['photo'] = '$baseUrl${item['photo']}';
        }
      }

      return jsonList.map((json) => Pet.fromJson(json)).toList();
    } else {
      throw Exception('Failed to fetch user pets');
    }
  }

  Future<void> updatePetInfoFull(int petId, Pet pet) async {
    final token = await _getTokenOrThrow();

    var uri = Uri.parse('$baseUrl/pet/update/$petId');

    var request = http.MultipartRequest('PUT', uri);
    request.headers['Authorization'] = 'Bearer $token';

    request.fields['name'] = pet.name ?? '';
    request.fields['gender'] = pet.gender ?? '';
    request.fields['birth_date'] = pet.birthDate ?? '';
    request.fields['breed'] = pet.breed ?? '';
    request.fields['type'] = pet.type ?? '';

    var response = await request.send();

    if (response.statusCode != 200) {
      final error = await response.stream.bytesToString(); 
      throw Exception('Failed to update pet info: $error');
    }
  }

  Future<void> deletePet(int petId) async {
    final token = await _getTokenOrThrow();

    final url = Uri.parse('$baseUrl/pet/delete/$petId');

    final response = await http.delete(
      url,
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete pet');
    }
  }
}

