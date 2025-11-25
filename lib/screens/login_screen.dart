import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../providers/school_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  
  bool _isLogin = true; // Chuyển đổi Đăng nhập / Đăng ký
  bool _isLoading = false;
  String _selectedRole = 'Student';

  Future<void> _submit() async {
    setState(() => _isLoading = true);
    final authService = AuthService();
    
    try {
      if (_isLogin) {
        // Đăng nhập
        await authService.signIn(
          _emailController.text.trim(), 
          _passwordController.text.trim()
        );
        // Lấy thông tin user load vào Provider
        if (context.mounted) {
           await Provider.of<SchoolProvider>(context, listen: false).fetchUserProfile();
        }
      } else {
        // Đăng ký
        await authService.signUp(
          _emailController.text.trim(), 
          _passwordController.text.trim(),
          _nameController.text.trim(),
          _selectedRole,
        );
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đăng ký thành công! Hãy đăng nhập.')));
          setState(() => _isLogin = true);
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Lỗi: $e')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_isLogin ? 'ĐĂNG NHẬP' : 'ĐĂNG KÝ', 
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.indigo)),
                  const SizedBox(height: 20),
                  if (!_isLogin)
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(labelText: 'Họ và tên', prefixIcon: Icon(Icons.person)),
                    ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _emailController,
                    decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email)),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Mật khẩu', prefixIcon: Icon(Icons.lock)),
                  ),
                  const SizedBox(height: 10),
                  if (!_isLogin)
                     DropdownButtonFormField<String>(
                      value: _selectedRole,
                      decoration: const InputDecoration(prefixIcon: Icon(Icons.category), labelText: 'Vai trò'),
                      items: const [
                         DropdownMenuItem(value: 'Student', child: Text('Học Sinh')),
                         DropdownMenuItem(value: 'Teacher', child: Text('Giáo Viên')),
                      ],
                      onChanged: (val) => setState(() => _selectedRole = val!),
                    ),
                  const SizedBox(height: 20),
                  _isLoading 
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
                        child: Text(_isLogin ? 'Đăng Nhập' : 'Đăng Ký'),
                      ),
                  TextButton(
                    onPressed: () => setState(() => _isLogin = !_isLogin),
                    child: Text(_isLogin ? 'Chưa có tài khoản? Đăng ký' : 'Đã có tài khoản? Đăng nhập'),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}