import 'package:flutter/material.dart';

class BmiPage extends StatefulWidget {
  const BmiPage({super.key});

  @override
  State<BmiPage> createState() => _BmiPageState();
}

class _BmiPageState extends State<BmiPage> {

  final heightController = TextEditingController();//Controller nhập dữ liệu
  final weightController = TextEditingController();

  double bmi = 0;
  String result = "";

  void calculateBMI() {
    double height = double.tryParse(heightController.text) ?? 0;//Chuyển dữ liệu từ text sang số
    double weight = double.tryParse(weightController.text) ?? 0;//?? 0 Nếu nhập sai:abc tryParse() sẽ trả về null nên: null ?? 0

    if (height > 0 && weight > 0) {
      bmi = weight / (height * height);

      if (bmi < 18.5) {
        result = "Thiếu cân";
      } else if (bmi < 25) {
        result = "Bình thường";
      } else if (bmi < 30) {
        result = "Thừa cân";
      } else {
        result = "Béo phì";
      }

      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tính chỉ số BMI"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// Height
            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Chiều cao (m)",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            /// Weight
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Cân nặng (kg)",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            /// Button
            ElevatedButton(
              onPressed: calculateBMI,
              child: const Text("Tính BMI"),
            ),

            const SizedBox(height: 20),

            /// Result
            if (bmi > 0)
              Column(
                children: [
                  Text(
                    "Chỉ số BMI: ${bmi.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Phân loại: $result",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}