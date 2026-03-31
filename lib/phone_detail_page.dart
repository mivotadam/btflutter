import 'package:flutter/material.dart';
import 'cart_manager.dart';

class PhoneDetailPage extends StatelessWidget {
  final Map<String, dynamic> phone;
  const PhoneDetailPage({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(phone['title'])),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(phone['thumbnail'], height: 300, fit: BoxFit.contain),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(phone['title'], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text("\$${phone['price']}", style: const TextStyle(fontSize: 20, color: Colors.red)),
                  const SizedBox(height: 10),
                  Text(phone['description'] ?? "Mô tả sản phẩm đang cập nhật..."),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, padding: const EdgeInsets.all(15)),
          onPressed: () {
            CartManager.addToCart(phone);
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Đã thêm vào giỏ hàng!")));
          },
          child: const Text("THÊM VÀO GIỎ HÀNG", style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}