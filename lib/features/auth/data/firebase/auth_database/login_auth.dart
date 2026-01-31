import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

class LoginAuth
{
  Future<void> loginWithEmailAndPassword({required String email ,
    required String password}) async
  {

       final user = await
       FirebaseAuth.instance.signInWithEmailAndPassword(
           email: email,
           password: password);
   }
   

  }


