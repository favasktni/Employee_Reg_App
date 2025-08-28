import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/utils/constant/coustom_container_two.dart';
import 'package:flutter/material.dart';
import 'package:final_project/utils/constant/app_colors.dart';
import 'package:final_project/utils/constant/fonts.dart';
import 'employee_bio.dart';
import 'package:final_project/class/employee_class.dart';

class EmployeeListPage extends StatelessWidget {
  const EmployeeListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Employee List",
          style: TextStyle(
            fontFamily: AppFonts.appfonts,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: Colors.transparent,
      ),
      backgroundColor: Colors.grey[100],
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'assets/img/BG1.jpg',
              fit: BoxFit.cover,
            ),
          ),
          // Light blur over background
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: Container(color: Colors.black.withOpacity(0.05)),
            ),
          ),
          // Employee list
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('employee_datas')
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final docs = snapshot.data!.docs;

              if (docs.isEmpty) {
                return const Center(
                  child: Text(
                    "No employees registered yet.",
                    style: TextStyle(fontSize: 16),
                  ),
                );
              }

              return ListView.separated(
                itemCount: docs.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 15),
                padding: const EdgeInsets.all(15),
                itemBuilder: (context, index) {
                  final data = docs[index].data() as Map<String, dynamic>;

                  final employee = Employee(
                    name: data['Employeename'] ?? '',
                    age: int.tryParse(data['Employeeage'] ?? '0') ?? 0,
                    aadhar: data['Employeeaadhaar'] ?? '',
                    phone: data['Employeephone'] ?? '',
                    workPosition: data['Workposition'] ?? '',
                  );

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              EmployeeDetailPage(employee: employee),
                        ),
                      );
                    },
                    child: RepaintBoundary(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: CustomGlassContainer(
                          padding: const EdgeInsets.all(20),
                          child: Row(
                            children: [
                              const CircleAvatar(
                                radius: 25,
                                backgroundColor: AppColors.appcolor,
                                child: Icon(Icons.person, color: Colors.white),
                              ),
                              const SizedBox(width: 15),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    employee.name,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontFamily: AppFonts.appfonts,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    employee.workPosition,
                                    style: const TextStyle(
                                        fontSize: 14, color: Colors.white60),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              const Icon(Icons.arrow_forward_ios, size: 18),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
