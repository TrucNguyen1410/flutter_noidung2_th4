import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Đăng nhập
  Future<User?> signIn(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      return result.user;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // Đăng ký (Tự động tạo thông tin user trong Firestore)
  Future<void> signUp(String email, String password, String fullName, String role) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      
      // Lưu thông tin bổ sung vào Firestore collection 'users'
      await _db.collection('users').doc(result.user!.uid).set({
        'email': email,
        'fullName': fullName,
        'role': role,
        'studentId': 'SV${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}', // Tạo MSSV giả
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}