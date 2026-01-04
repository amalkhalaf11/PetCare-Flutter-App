import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    // فحص بسيط: إذا غير مسجل دخول، أرسله لصفحة الترحيب مثلاً
    bool isLoggedIn = false; 
    if (!isLoggedIn && route != '/store-welcome') {
      return const RouteSettings(name: '/store-welcome');
    }
    return null;
  }
}
