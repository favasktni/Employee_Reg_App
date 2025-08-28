import 'dart:ui';

import 'package:final_project/utils/constant/coustom_container_two.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:final_project/providers/employee_provider.dart';
import 'package:final_project/providers/user_registration_provider.dart';
import 'package:final_project/utils/constant/coustom_widget.dart';
import 'package:final_project/utils/constant/fonts.dart';
import 'package:final_project/class/employee_class.dart';
import 'package:final_project/homepage/homepage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserRegistrationPage extends StatelessWidget {
  const UserRegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserRegistrationProvider(),
      child: const _UserRegistrationBody(),
    );
  }
}

class _UserRegistrationBody extends StatelessWidget {
  const _UserRegistrationBody({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UserRegistrationProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Employee Registration",
          style: TextStyle(fontFamily: AppFonts.appfonts),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      backgroundColor: Colors.grey[100],
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/img/BG1.jpg',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
              child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2))),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: CustomGlassContainer(
                child: Form(
                  key: provider.formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // const CircleAvatar(
                      //   radius: 35,
                      //   backgroundColor: Colors.white,
                      //   child: CircleAvatar(
                      //     radius: 34,
                      //     child: Icon(Icons.person, size: 40),
                      //   ),
                      // ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: CustomTextField(
                              label: 'Name',
                              keyboardType: TextInputType.text,
                              focusNode: FocusNode(),
                              controller: provider.nameController,
                              validator: (value) =>
                                  value == null || value.isEmpty
                                      ? "Enter a name"
                                      : null,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 1,
                            child: CustomTextField(
                              label: 'Age',
                              keyboardType: TextInputType.number,
                              focusNode: FocusNode(),
                              controller: provider.ageController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Enter an age";
                                }
                                final age = int.tryParse(value);
                                if (age == null || age < 18) {
                                  return "Age must be 18+";
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      CustomTextField(
                        label: 'Aadhar ID',
                        keyboardType: TextInputType.number,
                        controller: provider.aadharController,
                        focusNode: FocusNode(),
                        validator: (value) =>
                            value == null || value.length != 12
                                ? "Invalid Aadhar"
                                : null,
                      ),
                      const SizedBox(height: 20),
                      CustomTextField(
                        label: 'Phone Number',
                        keyboardType: TextInputType.phone,
                        controller: provider.phoneController,
                        focusNode: FocusNode(),
                        validator: (value) =>
                            value == null || value.length != 10
                                ? "Invalid phone number"
                                : null,
                      ),
                      const SizedBox(height: 20),
                      CustomTextField(
                        label: 'Work Position',
                        keyboardType: TextInputType.text,
                        controller: provider.workPositionController,
                        focusNode: FocusNode(),
                        validator: (value) => value == null || value.isEmpty
                            ? "Enter a work position"
                            : null,
                      ),
                      const SizedBox(height: 20),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        child: CustomButton(
                          label: "Register",
                          onPressed: () async {
                            if (provider.validateForm()) {
                              try {
                                await FirebaseFirestore.instance
                                    .collection('employee_datas')
                                    .add({
                                  "Employeename": provider.nameController.text,
                                  "Employeeage": provider.ageController.text,
                                  'Employeeaadhaar':
                                      provider.aadharController.text,
                                  'Employeephone':
                                      provider.phoneController.text,
                                  'Workposition':
                                      provider.workPositionController.text,
                                  'timestamp': Timestamp.now(),
                                });
                              } catch (e) {
                                print('Firestore error: $e');
                              }

                              final employeeProvider =
                                  Provider.of<EmployeeProvider>(context,
                                      listen: false);

                              final newEmployee = Employee(
                                name: provider.nameController.text,
                                age:
                                    int.tryParse(provider.ageController.text) ??
                                        0,
                                aadhar: provider.aadharController.text,
                                phone: provider.phoneController.text,
                                workPosition:
                                    provider.workPositionController.text,
                              );

                              employeeProvider.addEmployee(newEmployee);

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Employee Registered')),
                              );

                              provider.clearForm();
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const HomePage()),
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
