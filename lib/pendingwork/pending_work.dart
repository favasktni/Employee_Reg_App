import 'dart:ui';

import 'package:final_project/homepage/homepage.dart';
import 'package:final_project/providers/pending_workprovider.dart';
import 'package:final_project/utils/constant/coustom_container_two.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:final_project/utils/constant/coustom_widget.dart';
import 'package:final_project/utils/constant/fonts.dart';

class PendingWorkPage extends StatelessWidget {
  PendingWorkPage({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PendingWorkProvider>(context);

    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: const Text(
            'Register Work',
            style: TextStyle(fontFamily: AppFonts.appfonts),
          ),
          elevation: 0,
        ),
        backgroundColor: Colors.grey[100],
        //background-image-section
        body: Stack(children: [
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
              padding: const EdgeInsets.all(15),
              child: CustomGlassContainer(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        label: "Name",
                        controller: provider.nameController,
                        focusNode: FocusNode(),
                        keyboardType: TextInputType.text,
                        validator: (value) => value == null || value.isEmpty
                            ? "Enter name"
                            : null,
                      ),
                      const SizedBox(height: 20),
                      CustomTextField(
                        label: "Place",
                        controller: provider.placeController,
                        focusNode: FocusNode(),
                        keyboardType: TextInputType.text,
                        validator: (value) => value == null || value.isEmpty
                            ? "Enter place"
                            : null,
                      ),
                      const SizedBox(height: 20),
                      CustomTextField(
                        label: "Work Details",
                        controller: provider.workDetailsController,
                        focusNode: FocusNode(),
                        keyboardType: TextInputType.text,
                        validator: (value) => value == null || value.isEmpty
                            ? "Enter work details"
                            : null,
                      ),
                      const SizedBox(height: 20),
                      CustomTextField(
                        label: "Amount",
                        controller: provider.amountController,
                        focusNode: FocusNode(),
                        keyboardType: TextInputType.number,
                        validator: (value) => value == null || value.isEmpty
                            ? "Enter amount"
                            : null,
                      ),
                      const SizedBox(height: 30),
                      CustomButton(
                        label: "Save",
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            final work = PendingWork(
                              name: provider.nameController.text,
                              place: provider.placeController.text,
                              workDetails: provider.workDetailsController.text,
                              amount: provider.amountController.text,
                            );

                            provider.addWork(work);
                            await provider.saveWorkToFirebase(work);
                            provider.clearForm();
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const HomePage()),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("Work saved to Firebase")),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ]));
  }
}
