import 'dart:ui';

import 'package:final_project/utils/constant/app_colors.dart';
import 'package:final_project/utils/constant/coustom_container_two.dart';
import 'package:flutter/material.dart';
import 'package:final_project/utils/constant/fonts.dart';
import 'package:final_project/class/employee_class.dart';

class EmployeeDetailPage extends StatelessWidget {
  final Employee employee;

  const EmployeeDetailPage({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "${employee.name}'s Bio",
          style: const TextStyle(
            fontFamily: AppFonts.appfonts,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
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
            child: CustomGlassContainer(
              margin: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    employee.name,
                    style: const TextStyle(
                        fontFamily: AppFonts.appfonts,
                        fontSize: 23,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  Table(
                    columnWidths: const {
                      0: IntrinsicColumnWidth(),
                      1: FlexColumnWidth(),
                    },
                    border: TableBorder.all(
                        color: Colors.black12,
                        width: 1,
                        borderRadius: BorderRadius.circular(10)),
                    children: [
                      buildTableRow("Aadhar", employee.aadhar),
                      buildTableRow("Phone", employee.phone),
                      buildTableRow("Position", employee.workPosition),
                      buildTableRow("Age", employee.age.toString()),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  TableRow buildTableRow(String title, String value) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            title,
            style: const TextStyle(
              fontFamily: AppFonts.appfonts,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: Text(
            value,
            style: const TextStyle(
              fontFamily: AppFonts.appfonts,
              // fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}
