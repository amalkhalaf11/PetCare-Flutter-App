import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pet_care_final1/views/widgets/make_store/my_store_main_page.dart';

class StoreReadyPage extends StatefulWidget {
  @override
  _StoreReadyPageState createState() => _StoreReadyPageState();
}

class _StoreReadyPageState extends State<StoreReadyPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
       Get.off(() =>  const MyStoreMainPage());
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Your store is ready to add products')),
    );
  }
}
