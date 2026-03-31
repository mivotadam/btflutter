import 'package:flutter/material.dart';

import 'bt1.dart';
import 'bt2.dart';
import 'my_list_place.dart';
import 'my_product.dart';
import 'login_pag.dart';
import '1register_page.dart';
import 'bmi_page.dart';
import 'feedback_page.dart';

void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const MyHome(),
    );
  }
}


class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {

  int selectedIndex = 0;

  final items = <({String title, Widget page})>[
    (title: " MyPlace", page: const Exe1()),
    (title: "MyClass", page: const Exe2()),
    (title: "List Place", page: const Exe3()),
    (title: "Product", page: const Exe4()),
    (title: "Login Form", page: const LoginPage()),
    (title: "Register Form", page: const RegisterPage()),
    (title: "BMI Calculator", page: const BmiPage()),
    (title: "Feedback Form", page: const FeedbackPage()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(items[selectedIndex].title),
      ),

      
      drawer: Drawer(
        child: ListView(
          children: [

            ///Header
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                "Danh sách bài tập",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
            ),

            ///List bài
            for (int i = 0; i < items.length; i++)
              ListTile(
                leading: const Icon(Icons.book),
                title: Text(items[i].title),
                selected: selectedIndex == i,

                onTap: () {
                  setState(() {
                    selectedIndex = i;
                  });

                  Navigator.pop(context); //đóng drawer
                },
              ),
          ],
        ),
      ),

    
      body: items[selectedIndex].page,
    );
  }
}