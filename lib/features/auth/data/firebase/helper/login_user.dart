import 'package:firebase_auth/firebase_auth.dart';

Future<void> loginUser(String email, String password) async {
  final user = await
  FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password);
}