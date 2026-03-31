import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class ProfilePage extends StatelessWidget {
  final String token; // Nhận token được truyền từ Home sang

  const ProfilePage({super.key, required this.token});

  // Gọi API
  Future<Map<String, dynamic>> _getUserProfile() async {
    final response = await Dio().get(
      'https://dummyjson.com/auth/me',
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    return response.data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User API hiện tại "),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _getUserProfile(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Lỗi tải dữ liệu: ${snapshot.error}"));
          } else if (!snapshot.hasData) {
            return const Center(child: Text("Không có dữ liệu"));
          }

          final user = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                //avatar
                Center(
                  child: CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(user['image']),
                  ),
                ),
                const SizedBox(height: 16),

                //Tên
                Text(
                  "${user['firstName']} ${user['lastName']}",
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text(
                  "@${user['username']}",
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 24),
                const Divider(),

                //bốc từ API
                _buildInfoTile(Icons.email, "Email", user['email']),
                _buildInfoTile(Icons.phone, "Số điện thoại", user['phone']),
                _buildInfoTile(Icons.cake, "Tuổi", user['age'].toString()),
                _buildInfoTile(Icons.wc, "Giới tính", user['gender']),
                
                // Tránh lỗi crash nếu DummyJSON thay đổi cấu trúc địa chỉ
                _buildInfoTile(
                  Icons.location_on, 
                  "Địa chỉ", 
                  user['address'] != null ? user['address']['address'] : "Chưa cập nhật",
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // UI helper
  Widget _buildInfoTile(IconData icon, String title, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(value),
    );
  }
}