import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/app_models.dart';
import '../services/database_service.dart';

class SchoolProvider with ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  
  AppUser? _currentUser;
  
  AppUser? get currentUser => _currentUser;

  // Hàm gọi 1 lần khi đăng nhập thành công để lấy thông tin chi tiết (Tên, Role)
  Future<void> fetchUserProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      _currentUser = await _dbService.getUserData(user.uid);
      notifyListeners();
    }
  }

  void clearData() {
    _currentUser = null;
    notifyListeners();
  }
}