import 'package:flutter/material.dart';
import '1register_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final usernameController = TextEditingController();
    final passwordController = TextEditingController();
    //Đây là controller dùng để lấy dữ liệu từ TextField.
//usernameController Dùng để lấy tên đăng nhập
//passwordController Dùng để lấy mật khẩu

    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Đăng nhập"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Container(
          width: 350,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              /// Username
              TextField(
                controller: usernameController,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  labelText: "Tên người dùng",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              /// Pass
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.lock),
                  labelText: "Mật khẩu",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              /// Button login
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.login),
                label: const Text("Đăng nhập"),
              ),

              const SizedBox(height: 15),

              /// REGISTER + FORGOT PASSWORD
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  /// Register
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RegisterPage(),
                        ),
                      );
                    },
                    child: const Text("Đăng ký"),
                  ),

                  /// Forgot password
                  TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Chức năng quên mật khẩu"),
                        ),
                      );
                    },
                    child: const Text("Quên mật khẩu"),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}