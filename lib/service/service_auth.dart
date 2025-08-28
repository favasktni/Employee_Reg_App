import 'package:firebase_auth/firebase_auth.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AuthService {
  Future<void> signup({required String email, required String password}) async {
    try {
      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      String message = '';
      if (e.code == 'weak-password') {
        message = 'The password is too weak.';
      } else if (e.code == 'email-already-in-use') {
        message = 'An account already exists for that email.';
      } else {
        message = e.message ?? 'Unknown error occurred.';
      }
      Fluttertoast.showToast(msg: message);
      throw Exception(message); // throw to catch in UI
    } catch (e) {
      throw Exception('Something went wrong. Please try again.');
    }
  }

  Future<void> signin({required String email, required String password}) async {
    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      String message = '';
      if (e.code == 'user-not-found') {
        message = 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        message = 'Wrong password provided.';
      } else {
        message = e.message ?? 'Login failed. Please try again.';
      }

      Fluttertoast.showToast(msg: message);
      throw Exception(message);
    } catch (e) {
      throw Exception('Something went wrong. Please try again.');
    }
  }
}
