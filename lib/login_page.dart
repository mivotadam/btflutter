import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'my_home.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  
  final TextEditingController _userController = TextEditingController(text: 'emilys'); 
  final TextEditingController _passController = TextEditingController(text: 'emilyspass');
  bool _isLoading = false;

  void _login() async {
    setState(() => _isLoading = true);
    try {
      var response = await Dio().post('https://dummyjson.com/auth/login', data: {
        'username': _userController.text,
        'password': _passController.text,
      });

      if (response.statusCode == 200) {
        String token = response.data['accessToken'];
        if (mounted) {
          // pushReplacement xóa trang Login không cho Back lại
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => MyHome(token: token)),
          );
        }
      }
    } on DioException catch (e) {
      String msg = e.response?.data['message'] ?? "Đăng nhập thất bại";
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("LOGIN", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            TextField(controller: _userController, decoration: const InputDecoration(labelText: "Username")),
            TextField(controller: _passController, decoration: const InputDecoration(labelText: "Password"), obscureText: true),
            const SizedBox(height: 20),
            _isLoading 
              ? const CircularProgressIndicator()
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: _login, 
                      child: const Text("Login")
                    ),
                    
                    //KẾT NỐI NÚT REGISTER
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const RegisterPage()),
                        );
                      }, 
                      child: const Text("Register")
                    ),
                  ],
                ),
          ],
        ),
      ),
    );
  }
}