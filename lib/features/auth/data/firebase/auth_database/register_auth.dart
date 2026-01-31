import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:meals_app/helper/show_snack_bar.dart';

class RegisterAuth
{
  BuildContext context;

  RegisterAuth({required this.context});
  static Future<UserCredential> registerWithEmailAndPassword({
    required String email,
    required String password,
  }) async
  {
    final createUser =  await FirebaseAuth.instance.
    createUserWithEmailAndPassword(email: email, password: password);
    return createUser;
  }
}