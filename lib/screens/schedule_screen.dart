import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/app_models.dart';
import '../services/database_service.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('HH:mm - dd/MM/yyyy');

    return Scaffold(
      appBar: AppBar(title: const Text('Lịch học (Online)')),
      body: StreamBuilder<List<ScheduleItem>>(
        stream: DatabaseService().getSchedules(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return Center(child: Text('Lỗi: ${snapshot.error}'));
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          
          final schedules = snapshot.data ?? [];

          if (schedules.isEmpty) {
            return const Center(child: Text('Chưa có lịch học nào trên Firebase.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: schedules.length,
            itemBuilder: (ctx, i) {
              final item = schedules[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(15),
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.indigo.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.class_, color: Colors.indigo),
                  ),
                  title: Text(item.subject, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5),
                      Text('GV: ${item.teacher} | Phòng: ${item.room}'),
                      Text(dateFormat.format(item.time), style: const TextStyle(color: Colors.red)),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}