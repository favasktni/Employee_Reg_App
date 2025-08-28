import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/utils/constant/coustom_container_two.dart';
import 'package:flutter/material.dart';
import 'package:final_project/utils/constant/app_colors.dart';
import 'package:final_project/utils/constant/fonts.dart';

class EmployeeSalaryPage extends StatelessWidget {
  const EmployeeSalaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          'Employee Salary',
          style: TextStyle(
            fontFamily: AppFonts.appfonts,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Stack(children: [
        Positioned.fill(
          child: Image.asset(
            'assets/img/BG1.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
            child:
                BackdropFilter(filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2))),
        StreamBuilder<QuerySnapshot>(
          stream:
              FirebaseFirestore.instance.collection('daily_wages').snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final documents = snapshot.data!.docs;

            if (documents.isEmpty) {
              return const Center(
                child: Text('No Salary Data Found',
                    style: TextStyle(fontSize: 16)),
              );
            }

            return Center(
              child: CustomGlassContainer(
                margin: const EdgeInsets.all(10),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal, // ✅ Fix right overflow
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: DataTable(
                      columnSpacing: 12,
                      headingRowColor: MaterialStateColor.resolveWith(
                          (states) => AppColors.appcolor.withOpacity(0.1)),
                      headingTextStyle: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        fontFamily: AppFonts.appfonts,
                        color: AppColors.appcolor,
                      ),
                      dataTextStyle: const TextStyle(
                        fontFamily: AppFonts.appfonts,
                        fontSize: 12,
                        color: Colors.black87,
                      ),
                      columns: const [
                        DataColumn(label: Text('Name')),
                        DataColumn(label: Text('Date')),
                        DataColumn(label: Text('Salary')),
                        DataColumn(label: Text('Hours')),
                        DataColumn(label: Text('Total')),
                      ],
                      rows: documents.map((doc) {
                        final data = doc.data() as Map<String, dynamic>;
                        final name = data['name'] ?? '';
                        final date = data['date'] ?? '';
                        final salary = (data['salary'] ?? 0).toDouble();
                        final hours = (data['hours'] ?? 0).toDouble();
                        final total = salary * hours;

                        return DataRow(
                          cells: [
                            DataCell(Text(name)),
                            DataCell(Text(date)),
                            DataCell(Text('₹${salary.toStringAsFixed(2)}')),
                            DataCell(Text(hours.toStringAsFixed(1))),
                            DataCell(Text('₹${total.toStringAsFixed(2)}')),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ]),
    );
  }
}
