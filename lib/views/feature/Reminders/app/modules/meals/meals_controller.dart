import 'package:get/get.dart';

class MealsController extends GetxController {
  var mealList = <Map<String, dynamic>>[
    {
      'name': 'Meat',
      'time': '8:00 AM',
      'active': false.obs,
      'days': [],
      'petIds': [],
    },
    {
      'name': 'Fish',
      'time': '11:00 AM',
      'active': false.obs,
      'days': [],
      'petIds': [],
    },
    {
      'name': 'Cheese',
      'time': '1:00 PM',
      'active': false.obs,
      'days': [],
      'petIds': [],
    },
    {
      'name': 'Snack',
      'time': '5:00 PM',
      'active': false.obs,
      'days': [],
      'petIds': [],
    },
    {
      'name': 'Meat',
      'time': '8:00 PM',
      'active': false.obs,
      'days': [],
      'petIds': [],
    },
  ].obs;

  void addOrUpdateMeal(Map<String, dynamic> data) {
    final index = data['index'];

    final newMeal = {
      'name': data['name'],
      'time': data['time'],
      'active': true.obs,
      'days': data['days'] ?? [],
      'petIds': data['petIds'] ?? [],
    };

    if (index != null && index is int && index >= 0 && index < mealList.length) {
      mealList[index] = newMeal; 
    } else {
      mealList.add(newMeal); 
    }
  }
}
