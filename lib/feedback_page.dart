import 'package:flutter/material.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {

  final nameController = TextEditingController();
  final contentController = TextEditingController();
  //TextEditingController dùng để lấy dữ liệu từ TextField.
//nameController → lấy tên người gửi phản hồi
//contentController → lấy nội dung góp ý
  int rating = 3;//giá tri sao ban đầu 

  void submitFeedback() {
    String name = nameController.text;//Lấy dữ liệu người dùng nhập
    String content = contentController.text;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Phản hồi đã gửi"),
        content: Text(
            "Họ tên: $name\nĐánh giá: $rating sao\nNội dung: $content"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gửi phản hồi"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Họ tên",
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField<int>(
              initialValue: rating,
              decoration: const InputDecoration(
                labelText: "Đánh giá (1-5)",
                border: OutlineInputBorder(),
              ),
              items: List.generate(
                5,
                (index) => DropdownMenuItem(
                  value: index + 1,
                  child: Text("${index + 1} sao"),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  rating = value!;
                });
              },
            ),

            const SizedBox(height: 15),

            TextField(
              controller: contentController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Nội dung góp ý",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            /// NÚT
            ElevatedButton.icon(
              onPressed: submitFeedback,
              icon: const Icon(Icons.send),
              label: const Text("Gửi phản hồi"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
            )
          ],
        ),
      ),
    );
  }
}