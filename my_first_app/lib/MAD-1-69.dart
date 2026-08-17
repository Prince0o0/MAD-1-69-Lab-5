import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp()); // เราจะเพิ่ม runApp ที่นี่
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Constructor

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // เราจะ return MaterialApp ที่นี่
      debugShowCheckedModeBanner: false, // ปิด Debug Banner
      home: MyHomePage(), // กำหนดหน้าแรกของแอป
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  final List<String> entries = const ['A', 'B', 'C'];

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> contactData = [
      {'name': 'สมชาย ใจดี', 'phone': '081-123-4567', 'icon': Icons.person},
      {'name': 'สมหญิง รักงาน', 'phone': '082-987-6543', 'icon': Icons.build},
      {'name': 'วิชัย มีสุข', 'phone': '083-555-1111', 'icon': Icons.movie},
      // ... รายชื่อผู้ติดต่อเพิ่มเติม
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('ปฏิบัติการบทที่ 5 - Layouts'), // อัปเดต title
        backgroundColor: const Color.fromARGB(
          255,
          0,
          112,
          32,
        ), // เปลี่ยนสีตามต้องการ
      ),

      body: Stack(
        alignment:
            Alignment.center, // จัดกึ่งกลาง children ที่ไม่ได้กำหนดตำแหน่ง
        children: <Widget>[
          // วิดเจ็ตล่างสุด (วาดก่อน)
          Container(width: 200, height: 200, color: Colors.blue),
          // วิดเจ็ตบนสุด (วาดสุดท้าย)
          Positioned(
            top: 80.0,
            left: 5.0,
            child: Container(width: 100, height: 100, color: Colors.red),
          ),
          // วิดเจ็ตกลาง
          Positioned(
            top: 10.0,
            right: 10.0,
            child: Container(width: 100, height: 100, color: Colors.green),
          ),
          // Text ก็ถูกจัดกึ่งกลางตาม alignment เริ่มต้นด้วย
          const Text(
            'Layered',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ],
      ),
    );
  }
}
