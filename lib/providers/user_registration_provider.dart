import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class User {
  final String name;
  final String age;
  final String aadhar;
  final String phone;
  final String workPosition;

  User({
    required this.name,
    required this.age,
    required this.aadhar,
    required this.phone,
    required this.workPosition,
  });
}

class UserRegistrationProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController aadharController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController workPositionController = TextEditingController();

  bool validateForm() {
    return formKey.currentState?.validate() ?? false;
  }

  Future<void> saveUserToFirebase(User user) async {
    await FirebaseFirestore.instance.collection('users').add({
      'name': user.name,
      'age': user.age,
      'aadhar': user.aadhar,
      'phone': user.phone,
      'workPosition': user.workPosition,
      'timestamp': Timestamp.now(),
    });
  }

  void clearForm() {
    nameController.clear();
    ageController.clear();
    aadharController.clear();
    phoneController.clear();
    workPositionController.clear();
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    aadharController.dispose();
    phoneController.dispose();
    workPositionController.dispose();
    super.dispose();
  }
}
