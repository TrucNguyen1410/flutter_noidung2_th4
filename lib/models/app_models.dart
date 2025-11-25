import 'package:cloud_firestore/cloud_firestore.dart';

// Model người dùng (Học sinh/Giáo viên)
class AppUser {
  final String id;
  final String email;
  final String fullName;
  final String role; // 'Student' hoặc 'Teacher'
  final String studentId; // MSSV (nếu là học sinh)

  AppUser({
    required this.id,
    required this.email,
    required this.fullName,
    required this.role,
    this.studentId = '',
  });

  factory AppUser.fromMap(Map<String, dynamic> data, String id) {
    return AppUser(
      id: id,
      email: data['email'] ?? '',
      fullName: data['fullName'] ?? 'Người dùng',
      role: data['role'] ?? 'Student',
      studentId: data['studentId'] ?? '',
    );
  }
}

// Model Lịch học
class ScheduleItem {
  final String id;
  final String subject;
  final String room;
  final String teacher;
  final DateTime time;

  ScheduleItem({
    required this.id,
    required this.subject,
    required this.room,
    required this.teacher,
    required this.time,
  });

  factory ScheduleItem.fromMap(Map<String, dynamic> data, String id) {
    return ScheduleItem(
      id: id,
      subject: data['subject'] ?? '',
      room: data['room'] ?? '',
      teacher: data['teacher'] ?? '',
      time: (data['time'] as Timestamp).toDate(),
    );
  }
}

// Model Điểm số
class GradeItem {
  final String id;
  final String subject;
  final double midTerm;
  final double finalTerm;

  GradeItem({
    required this.id,
    required this.subject,
    required this.midTerm,
    required this.finalTerm,
  });

  double get average => (midTerm * 0.3) + (finalTerm * 0.7);

  factory GradeItem.fromMap(Map<String, dynamic> data, String id) {
    return GradeItem(
      id: id,
      subject: data['subject'] ?? '',
      midTerm: (data['midTerm'] as num).toDouble(),
      finalTerm: (data['finalTerm'] as num).toDouble(),
    );
  }
}