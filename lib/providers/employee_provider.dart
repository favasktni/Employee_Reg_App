import 'package:flutter/material.dart';
import 'package:final_project/class/employee_class.dart'; // ✅ Correct model import

class EmployeeProvider extends ChangeNotifier {
  final List<Employee> _employees = [];

  List<Employee> get employees => _employees;

  void addEmployee(Employee employee) {
    _employees.add(employee);
    notifyListeners();
  }
}
