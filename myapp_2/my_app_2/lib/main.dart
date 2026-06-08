import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'อัลบั้มภาพ V1.0',
      theme: ThemeData(
        // แก้ไขพิมพ์ตกคำว่า ColorScheme
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 95, 6, 33),
        ),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'อัลบั้มภาพ'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // ย้ายตัวแปรออกมาไว้นอก build เพื่อประสิทธิภาพที่ดีขึ้น (Good Practice)
  final List<Map<String, String>> users = [
    {'name': 'สิรภพ พัฒนปรีชา', 'image': 'assets/images/img1.png'},
    {'name': 'พร้อมพงศ์ ศรีสุข', 'image': 'assets/images/img2.png'},
    {'name': 'กุลนันท์ ชัยภูมิ', 'image': 'assets/images/img3.png'},
    {'name': 'ภูวดล แสนสุวรรณวงศ์', 'image': 'assets/images/img4.png'},
    {'name': 'บุณยภู นพรัตน์พร', 'image': 'assets/images/img5.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          // แนะนำให้ใส่ itemCount เสมอ เพื่อจำกัดจำนวนการสร้างตามขนาดของข้อมูล
          itemCount: users.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundImage: AssetImage(users[index]['image']!),
                    ),
                    const SizedBox(width: 20),
                    Text(
                      users[index]['name']!,
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}