import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'login_page.dart';
import 'profile_page.dart';
import 'author_page.dart';
import 'phone_product_page.dart';

class MyHome extends StatelessWidget {
  final String token;
  const MyHome({super.key, required this.token});

  //gọi API
  Future<Map<String, dynamic>> _getCurrentUser() async {
    var response = await Dio().get(
      'https://dummyjson.com/auth/me',
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    return response.data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Trang chủ"),
        //AVATAR cua API
        actions: [
          FutureBuilder<Map<String, dynamic>>(
            future: _getCurrentUser(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: SizedBox(
                    width: 20, 
                    height: 20, 
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)
                  ),
                );
              }
              if (snapshot.hasError || !snapshot.hasData) {
                return const Icon(Icons.account_circle);
              }

              final user = snapshot.data!;
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProfilePage(token: token)),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 15.0),
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white,
                    backgroundImage: NetworkImage(user['image']),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            //header hiển thị thông tin User
            FutureBuilder<Map<String, dynamic>>(
              future: _getCurrentUser(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const DrawerHeader(child: Center(child: CircularProgressIndicator()));
                }
                if (snapshot.hasError) {
                  return const DrawerHeader(child: Text("Lỗi tải thông tin"));
                }
                var user = snapshot.data!;
                return UserAccountsDrawerHeader(
                  accountName: Text("${user['firstName']} ${user['lastName']}"),
                  accountEmail: Text("${user['email']}"),
                  currentAccountPicture: CircleAvatar(
                    backgroundImage: NetworkImage("${user['image']}"),
                  ),
                );
              },
            ),

           
            ListTile(
              leading: const Icon(Icons.phone_android, color: Colors.orange),
              title: const Text("App Shop Điện Thoại"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const PhoneProductPage()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.info_outline, color: Colors.blue),
              title: const Text("Tác giả"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const AuthorPage()));
              },
            ),
            
            const Spacer(),
            const Divider(),
            
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Đăng xuất"),
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
      body: const Center(child: Text("Chào mừng bạn đã đăng nhập")),
    );
  }
}