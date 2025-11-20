



import 'package:toastification/toastification.dart';
import 'package:flutter/material.dart';

class Notifications {


  static void showError(String message, BuildContext context) {
    toastification.show(
      context: context,
      type: ToastificationType.error,
      style: ToastificationStyle.fillColored,
      autoCloseDuration: const Duration(seconds: 3),
      backgroundColor: Color(0xFF65C1F7),
      alignment: Alignment.topCenter,
      primaryColor: Color(0xFF65C1F7),
      closeOnClick: false,
      icon: Icon(Icons.error_outline, color: Colors.white),
      title: Text(
        'Por favor completa todos los campos',
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
    );
  }

  static void showSuccess(String message, BuildContext context) {
    toastification.show(
      context: context,
      type: ToastificationType.success,
      style: ToastificationStyle.fillColored,
      autoCloseDuration: const Duration(seconds: 3),
      backgroundColor: Color(0xFF65C1F7),
      alignment: Alignment.topCenter,
      primaryColor: Color(0xFF65C1F7),
      closeOnClick: false,
      icon: Icon(Icons.check_circle_outline, color: Colors.white),
      title: Text(
        message,
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
    );
  }
}