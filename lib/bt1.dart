import 'package:flutter/material.dart';

class Exe1 extends StatelessWidget {
  const Exe1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //(Back button)
      appBar: AppBar(
        title: const Text("Exercise 5 - MyPlace"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Image.network(
              "data:image/jpeg;base64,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",
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            // Title
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Đại nội Huế",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Huế, VietNam",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.red),
                      SizedBox(width: 4),
                      Text("5.0"),
                    ],
                  )
                ],
              ),
            ),

            // Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildButton(Icons.call, "CALL"),
                  _buildButton(Icons.near_me, "ROUTE"),
                  _buildButton(Icons.share, "SHARE"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Text
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "The Imperial City or Imperial Palace also known as Đại Nội, is a royal enclosure within the walled city of Huế, the former imperial capital of Vietnam during the Nguyễn dynasty. It contains the palaces that housed the imperial family, as well as shrines, gardens, and offices for mandarins",
                style: TextStyle(fontSize: 15, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Hàm helper tạo button
  Widget _buildButton(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue, size: 28),
        const SizedBox(height: 6),
        Text(
          text,
          style: const TextStyle(color: Colors.blue),
        ),
      ],
    );
  }
}