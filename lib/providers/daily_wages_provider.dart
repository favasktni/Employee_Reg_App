import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/class/wages_entry_class.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DailyWagesProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController hoursController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController salaryController = TextEditingController();

  final List<WageEntry> _wageEntries = [];

  List<WageEntry> get wageEntries => _wageEntries;

  DailyWagesProvider() {
    dateController.text = DateFormat('yyyy-MM-dd').format(DateTime.now());
  }

  void selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2022),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      dateController.text = DateFormat('yyyy-MM-dd').format(picked);
      notifyListeners();
    }
  }

  Future<void> saveWageToFirebase(WageEntry wage) async {
    await FirebaseFirestore.instance.collection('daily_wages').add({
      'name': wage.name,
      'date': wage.date,
      'hours': wage.hours,
      'salary': wage.salary,
      'timestamp': Timestamp.now(),
    });
  }

  Future<void> addWageEntry() async {
    final wage = WageEntry(
      name: nameController.text.trim(),
      date: dateController.text.trim(),
      hours: double.tryParse(hoursController.text.trim()) ?? 0,
      salary: double.tryParse(salaryController.text.trim()) ?? 0,
    );
    _wageEntries.add(wage);
    notifyListeners();
    await saveWageToFirebase(wage);
  }

  bool validateForm() {
    return formKey.currentState?.validate() ?? false;
  }

  void clearForm() {
    nameController.clear();
    hoursController.clear();
    salaryController.clear();
    dateController.text = DateFormat('yyyy-MM-dd').format(DateTime.now());
  }

  @override
  void dispose() {
    nameController.dispose();
    hoursController.dispose();
    dateController.dispose();
    salaryController.dispose();
    super.dispose();
  }
}
