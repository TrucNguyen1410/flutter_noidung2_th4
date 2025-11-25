import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/app_models.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Lấy thông tin User hiện tại
  Future<AppUser?> getUserData(String uid) async {
    DocumentSnapshot doc = await _db.collection('users').doc(uid).get();
    if (doc.exists) {
      return AppUser.fromMap(doc.data() as Map<String, dynamic>, doc.id);
    }
    return null;
  }

  // Stream Lịch học (Tự cập nhật khi Firestore thay đổi)
  Stream<List<ScheduleItem>> getSchedules() {
    return _db.collection('schedules').orderBy('time').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => ScheduleItem.fromMap(doc.data(), doc.id)).toList();
    });
  }

  // Stream Điểm số (Lọc theo userId - Ở đây demo lấy tất cả grades)
  Stream<List<GradeItem>> getGrades(String userId) {
    // Trong thực tế sẽ filter: .where('studentId', isEqualTo: userId)
    return _db.collection('grades').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => GradeItem.fromMap(doc.data(), doc.id)).toList();
    });
  }
}