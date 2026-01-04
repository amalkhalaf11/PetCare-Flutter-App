import 'package:get/get.dart';

class MedicineController extends GetxController {
  RxList<Map<String, dynamic>> medicineList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();

    
    medicineList.addAll([
      {
        'name': 'Milbactor',
        'time': '11:00 AM',
        'active': false.obs,
        'days': [],
        'petIds': [],
      },
      {
        'name': 'Cough liquid',
        'time': '1:00 PM',
        'active': false.obs,
        'days': [],
        'petIds': [],
      },
    ]);
  }

 void addOrUpdateMedicine(Map result) {
  final newItem = {
    'name': result['name'],
    'time': result['time'], 
    'active': true.obs,
    'days': result['days'] ?? [],
    'petIds': result['petIds'] ?? [],
  };

  if (result.containsKey('index')) {
    medicineList[result['index']] = newItem;
  } else {
    medicineList.add(newItem);
  }
}
}
