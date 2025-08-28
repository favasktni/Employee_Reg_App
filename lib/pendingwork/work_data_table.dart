import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/utils/constant/coustom_container_two.dart';
import 'package:flutter/material.dart';
import 'package:final_project/utils/constant/app_colors.dart';
import 'package:final_project/utils/constant/fonts.dart';

class PendingWorkTablePage extends StatelessWidget {
  const PendingWorkTablePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          'Pending Work List',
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
          stream: FirebaseFirestore.instance
              .collection('pending_works')
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final docs = snapshot.data!.docs;

            if (docs.isEmpty) {
              return const Center(
                child: Text(
                  'No Pending Work Found',
                  style: TextStyle(fontSize: 16),
                ),
              );
            }

            return Center(
              child: CustomGlassContainer(
                margin: const EdgeInsets.all(10),
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columnSpacing: 20,
                      headingRowColor: MaterialStateColor.resolveWith(
                          (states) => AppColors.appcolor.withOpacity(0.1)),
                      headingTextStyle: const TextStyle(
                        fontWeight: FontWeight.bold,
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
                        DataColumn(label: Text('Place')),
                        DataColumn(label: Text('Work')),
                        DataColumn(label: Text('Amount')),
                      ],
                      rows: docs.map((doc) {
                        final data = doc.data() as Map<String, dynamic>;
                        final name = data['name'] ?? '';
                        final place = data['place'] ?? '';
                        final work = data['workDetails'] ?? '';
                        final amount = data['amount'] ?? '';

                        return DataRow(
                          cells: [
                            DataCell(Text(name)),
                            DataCell(Text(place)),
                            DataCell(Text(work)),
                            DataCell(Text(amount.toString())),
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
