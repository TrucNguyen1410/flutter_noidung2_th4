import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'schedule_screen.dart';
import 'grade_screen.dart';
import '../services/auth_service.dart';
import '../providers/school_provider.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ScheduleScreen(),
    const GradeScreen(),
    const Center(child: Text("Hồ sơ - Đang cập nhật")), // Placeholder cho Profile
  ];

  @override
  void initState() {
    super.initState();
    // Đảm bảo load thông tin user khi vào màn hình chính
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SchoolProvider>(context, listen: false).fetchUserProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          // Xử lý nút Logout ở tab cuối cùng
          if (index == 3) { 
             AuthService().signOut();
             Provider.of<SchoolProvider>(context, listen: false).clearData();
          } else {
             setState(() => _selectedIndex = index);
          }
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Trang chủ'),
          NavigationDestination(icon: Icon(Icons.calendar_month), label: 'Lịch học'),
          NavigationDestination(icon: Icon(Icons.analytics), label: 'Điểm số'),
          NavigationDestination(icon: Icon(Icons.logout, color: Colors.red), label: 'Đăng xuất'),
        ],
      ),
    );
  }
}