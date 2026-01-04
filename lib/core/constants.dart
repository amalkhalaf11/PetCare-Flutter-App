import 'dart:ui';
import 'package:flutter/material.dart';


class ApiConstants {
  static const String baseUrl = 'http://192.168.5.8:8000'; 

  // static const String baseUrl = 'https://petcareapplication.pythonanywhere.com';
}

const kMainColor = Color(0xFFFAE39C);
const bottcolor = Color(0xFF356974);
const kLogo = 'assets/images/logo.png';

String fullUrl(String? path) {
  if (path == null || path.isEmpty) return '';
  if (path.startsWith("http")) return path; // رابط كامل
  return "${ApiConstants.baseUrl}$path";    // رابط نسبي
}


String fixUrl(String? path) {
  if (path == null || path.isEmpty) return '';
  
  // إذا الرابط كامل من PythonAnywhere، نبدله بالـ localhost
  if (path.startsWith("https://petcareapplication.pythonanywhere.com/media/")) {
    final relativePath = path.replaceFirst(
      "https://petcareapplication.pythonanywhere.com/",
      "",
    );
    return "https://petcareapplication.pythonanywhere.com/$relativePath"; // هون تعديل
  }

  // إذا الرابط كامل ويبدأ بـ http (لكن مش من PythonAnywhere) نرجعه كما هو
  if (path.startsWith("http")) return path;

  // مسار نسبي، نضيف له baseUrl
  return "https://petcareapplication.pythonanywhere.com/$path"; //هون تعديل
}


class StaticLists {
  static const List<String> countries = [
    'Syria',
    'Lebanon',
    'Iraq',
    'Jordan',
    'Palestine',
  ];

  static const List<String> categories = ['food', 'toys', 'cloths'];
  static const List<String> types = ['cat', 'dog'];

  final List<String> petTypes = ['Dog', 'Cat', 'Bird', 'Other'];
  final List<String> genders = ['Male', 'Female'];
  final List<String> breeds = ['Beagle', 'Persian', 'Siamese', 'Labrador', 'Bulldog'];
}

AppBar buildAppBar(String title,
        {TextAlign textAlign = TextAlign.center,
        Color textColor = Colors.black}) =>
    AppBar(
      title: Text(
        title,
        textAlign: textAlign,
        style: TextStyle(
          color: textColor,
        ),
      ),
      centerTitle: textAlign == TextAlign.center,
      backgroundColor: kMainColor,
    );
