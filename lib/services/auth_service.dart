import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ================= SIGN UP =================
  Future<void> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    UserCredential cred =
    await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // send verification mail
    await cred.user!.sendEmailVerification();

    // save user data
    await _db.collection('users').doc(cred.user!.uid).set({
      'uid': cred.user!.uid,
      'name': name,
      'email': email,
      'phone': phone,
      'createdAt': Timestamp.now(),
    });

    // logout after signup
    await _auth.signOut();
  }

  // ================= LOGIN =================
  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // ================= LOGOUT =================
  Future<void> logout() async {
    await _auth.signOut();
  }
}
