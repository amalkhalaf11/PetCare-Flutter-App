import 'package:get/get.dart';

class Meal {
  String label;
  DateTime time;
  RxBool active;
  List<int> days;
  List<int> petIds;

  Meal({
    required this.label,
    required this.time,
    required this.active,
    required this.days,
    required this.petIds,
  });
}
