import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // REGISTER (POST)
  Future<void> registerUser(String email, String password) async {
    UserCredential userCred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await _firestore.collection('users').doc(userCred.user!.uid).set({
      'email': email,
      'uid': userCred.user!.uid,
      'createdAt': Timestamp.now(),
    });

    print("User registered & stored in Firestore");
  }

  // LOGIN (GET)
  Future<void> loginUser(String email, String password) async {
    UserCredential userCred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    DocumentSnapshot userDoc = await _firestore
        .collection('users')
        .doc(userCred.user!.uid)
        .get();

    print("Backend data:");
    print(userDoc.data());
  }
}
