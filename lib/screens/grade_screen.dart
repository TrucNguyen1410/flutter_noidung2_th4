import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/app_models.dart';
import '../services/database_service.dart';

class GradeScreen extends StatelessWidget {
  const GradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser?.uid ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('Bảng điểm (Online)')),
      body: StreamBuilder<List<GradeItem>>(
        stream: DatabaseService().getGrades(userId),
        builder: (context, snapshot) {
          if (snapshot.hasError) return Center(child: Text('Lỗi: ${snapshot.error}'));
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());

          final grades = snapshot.data ?? [];

          if (grades.isEmpty) {
            return const Center(child: Text('Chưa có bảng điểm trên Firebase.'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(10),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: DataTable(
                  columnSpacing: 20,
                  headingRowColor: MaterialStateProperty.all(Colors.grey[200]),
                  columns: const [
                    DataColumn(label: Text('Môn học', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('GK', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('CK', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('TB', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo))),
                  ],
                  rows: grades.map((g) => DataRow(cells: [
                    DataCell(Text(g.subject, style: const TextStyle(fontWeight: FontWeight.w500))),
                    DataCell(Text(g.midTerm.toString())),
                    DataCell(Text(g.finalTerm.toString())),
                    DataCell(Text(g.average.toStringAsFixed(1), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo))),
                  ])).toList(),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}