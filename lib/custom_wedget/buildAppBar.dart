import 'package:flutter/material.dart';
import 'package:get/get.dart';

PreferredSizeWidget buildAppBarnav(BuildContext context, int index) {
  final titles = ['Home', 'My Pets', 'Add Pet', 'Profile', 'Chat'];

  return AppBar(
    title: Text(
      titles[index],
      style: const TextStyle(fontWeight: FontWeight.bold),
    ),
    centerTitle: true,
    actions: [
      IconButton(
        icon: Image.asset(
          'assets/images/doctor_image.png',
          width: 24,
          height: 24,
          color: Theme.of(context).iconTheme.color,
        ),
        onPressed: () => Get.toNamed('/doctor'),
      ),
      IconButton(
        icon: Image.asset(
          'assets/images/alerts_image.png',
          width: 24,
          height: 24,
          color: Theme.of(context).iconTheme.color,
        ),
        onPressed: () => Get.toNamed('/alerts'),
      ),
    ],
  );
}
