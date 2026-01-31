import 'package:firebase_auth/firebase_auth.dart';

class SignOut
{
  static Future<void> signOut() async
  {
    final user = await FirebaseAuth.instance.signOut();
  }
}