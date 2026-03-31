import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'phone_detail_page.dart'; 
import 'cart_page.dart';        
import 'cart_manager.dart';    

class PhoneProductPage extends StatelessWidget {
  const PhoneProductPage({super.key});

  Future<List<dynamic>> _fetchPhones() async {
    final response = await Dio().get('https://dummyjson.com/products/category/smartphones');
    return response.data['products'];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shop điện thoại giá đắt"),
        backgroundColor: Colors.orangeAccent,
        actions: [
          //Nút giỏ hàng
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartPage()),
              );
            },
          )
        ],
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _fetchPhones(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text("Lỗi tải sản phẩm"));
          }

          final phones = snapshot.data!;

          return GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: phones.length,
            itemBuilder: (context, index) {
              final phone = phones[index];
              
              //gestureDetectorreDetector:nhấn vào toàn bộ Card để xem chi tiết
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PhoneDetailPage(phone: phone),
                    ),
                  );
                },
                child: Card(
                  elevation: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Image.network(
                          phone['thumbnail'],
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              phone['title'],
                              style: const TextStyle(fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              "\$${phone['price']}",
                              style: const TextStyle(color: Colors.red, fontSize: 16),
                            ),
                            const SizedBox(height: 5),
                            
                            // Nút Mua 
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                minimumSize: const Size(double.infinity, 30),
                              ),
                              onPressed: () {
                                CartManager.addToCart(phone);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("Đã thêm ${phone['title']} vào giỏ!"),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                              child: const Text("Mua ngay", style: TextStyle(fontSize: 12, color: Colors.white)),
                            )
                          ],
                        ),
                      ),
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