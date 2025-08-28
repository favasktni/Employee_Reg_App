import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PendingWork {
  final String name;
  final String place;
  final String workDetails;
  final String amount;

  PendingWork({
    required this.name,
    required this.place,
    required this.workDetails,
    required this.amount,
  });
}

class PendingWorkProvider with ChangeNotifier {
  final List<PendingWork> _pendingWorkList = [];

  final TextEditingController nameController = TextEditingController();
  final TextEditingController placeController = TextEditingController();
  final TextEditingController workDetailsController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  List<PendingWork> get pendingWorkList => _pendingWorkList;

  void addWork(PendingWork work) {
    _pendingWorkList.add(work);
    notifyListeners();
  }

  Future<void> saveWorkToFirebase(PendingWork work) async {
    await FirebaseFirestore.instance.collection('pending_works').add({
      'name': work.name,
      'place': work.place,
      'workDetails': work.workDetails,
      'amount': work.amount,
      'timestamp': Timestamp.now(),
    });
  }

  void clearForm() {
    nameController.clear();
    placeController.clear();
    workDetailsController.clear();
    amountController.clear();
  }
}
