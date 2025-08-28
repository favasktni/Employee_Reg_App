// import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:ui';

import 'package:final_project/homepage/homepage.dart';
import 'package:final_project/providers/daily_wages_provider.dart';
import 'package:final_project/providers/employee_provider.dart';
import 'package:final_project/utils/constant/coustom_container_two.dart';
import 'package:final_project/utils/constant/coustom_widget.dart';
import 'package:final_project/utils/constant/fonts.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WagesEntryPage extends StatelessWidget {
  const WagesEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Wage Entry",
            style: TextStyle(fontFamily: AppFonts.appfonts)),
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
          )),
          Positioned.fill(
              child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2))),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Consumer2<DailyWagesProvider, EmployeeProvider>(
                builder: (context, wagesProvider, employeeProvider, _) {
                  return CustomGlassContainer(
                    child: Form(
                      key: wagesProvider.formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Autocomplete<String>(
                            optionsBuilder: (TextEditingValue value) {
                              if (value.text.isEmpty)
                                return const Iterable<String>.empty();
                              return employeeProvider.employees
                                  .map((e) => e.name)
                                  .where((name) => name
                                      .toLowerCase()
                                      .contains(value.text.toLowerCase()));
                            },
                            onSelected: (String selection) {
                              wagesProvider.nameController.text = selection;
                            },
                            fieldViewBuilder: (context, controller, focusNode,
                                onEditingComplete) {
                              return CustomTextField(
                                label: 'Name',
                                controller: wagesProvider.nameController,
                                focusNode: focusNode,
                                validator: (value) =>
                                    value == null || value.isEmpty
                                        ? "Enter a name"
                                        : null,
                              );
                            },
                          ),
                          const SizedBox(height: 20),
                          CustomTextField(
                            label: 'Date',
                            controller: wagesProvider.dateController,
                            focusNode: FocusNode(),
                            onTap: () => wagesProvider.selectDate(context),
                            readOnly: true,
                            validator: (value) => value == null || value.isEmpty
                                ? 'Enter a date'
                                : null,
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: CustomTextField(
                                  label: 'Salary',
                                  keyboardType: TextInputType.number,
                                  controller: wagesProvider.salaryController,
                                  focusNode: FocusNode(),
                                  validator: (value) =>
                                      value == null || value.isEmpty
                                          ? "Enter a salary"
                                          : null,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                flex: 1,
                                child: CustomTextField(
                                  label: 'Hours',
                                  keyboardType: TextInputType.number,
                                  controller: wagesProvider.hoursController,
                                  focusNode: FocusNode(),
                                  validator: (value) =>
                                      value == null || value.isEmpty
                                          ? "Enter hours"
                                          : null,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            child: CustomButton(
                              label: 'Save',
                              onPressed: () async {
                                if (wagesProvider.validateForm()) {
                                  await wagesProvider.addWageEntry();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text("Wage entry saved")),
                                  );
                                  wagesProvider.clearForm();
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => const HomePage()),
                                  );
                                }
                              },
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
