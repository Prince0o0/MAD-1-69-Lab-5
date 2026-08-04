import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp()); // เราจะเพิ่ม runApp ที่นี่
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Constructor

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      // เราจะ return MaterialApp ที่นี่
      debugShowCheckedModeBanner: false, // ปิด Debug Banner
      home: MyHomePage(), // กำหนดหน้าแรกของแอป
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chapter 3 Lab'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        // เพิ่ม Padding รอบ Column
        padding: const EdgeInsets.all(16.0),
        child: Column(
          // ใช้ Column สำหรับเลย์เอาต์แนวตั้ง
          crossAxisAlignment:
              CrossAxisAlignment.center, // จัดกึ่งกลางไอเท็มแนวนอน
          children: <Widget>[
            Image.network(
              'https://picsum.photos/seed/flutter/400/200',
              height: 150, // จำกัดความสูง
              fit: BoxFit.contain,
              loadingBuilder: (context, child, progress) {
                return progress == null
                    ? child
                    : const Center(child: CircularProgressIndicator());
              },
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Text(
                    'ไม่สามารถโหลดรูปภาพได้',
                    style: TextStyle(color: Colors.red),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            Image.asset(
              'assets/images/openclipart-vectors-tree-576847_120.png',
              height: 100,
              errorBuilder: (context, error, stackTrace) {
                // แนวปฏิบัติที่ดีแม้สำหรับ assets, เผื่อกรณีพาธผิด
                return const Text(
                  'เกิดข้อผิดพลาดในการโหลด asset',
                  style: TextStyle(color: Colors.red),
                );
              },
            ),
            const SizedBox(height: 20),

            Container(
              // กล่องสีอำพันจากแล็บ บทที่ 3
              width: 300.0, // หรือปรับตามต้องการ
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: const Color.fromARGB(
                  255,
                  0,
                  0,
                  0,
                ), // สีอำพันอ่อนลงเล็กน้อย
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Text(
                // คงข้อความไว้ก่อน
                'สวัสดี วิดเจ็ต Flutter!',
                textAlign: TextAlign.center,
                style: GoogleFonts.prompt(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(221, 255, 255, 255),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // ภาพที่เพิ่มตรงกลาง
            Image.asset(
              'assets/images/istockphoto-1234991640-2048x2048.webp',
              height: 150,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Text(
                  'เกิดข้อผิดพลาดในการโหลด asset',
                  style: TextStyle(color: Colors.red),
                );
              },
            ),
            const SizedBox(height: 30),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.center, // จัดกึ่งกลางปุ่มแนวนอน
              children: <Widget>[
                ElevatedButton(
                  onPressed: () {
                    print('กดปุ่ม Elevated');
                  },
                  child: const Text('Elevated'),
                ),
                const SizedBox(width: 15), // เว้นวรรคระหว่างปุ่ม
                OutlinedButton(
                  onPressed: () {
                    print('กดปุ่ม Outlined');
                  },
                  child: const Text('Outlined'),
                ),
                const SizedBox(width: 15), // เว้นวรรคระหว่างปุ่ม
                TextButton(
                  onPressed: () {
                    print('กดปุ่ม Next Text');
                  },
                  child: const Text('Next Text'),
                ),
              ],
            ),
            const SizedBox(height: 10),


            IconButton(
              onPressed: () {
                print('กดไอคอน Info');
              },
              icon: const Icon(Icons.info_outline),
              iconSize: 30,
              tooltip: 'ข้อมูล', // ข้อความช่วยเหลือ
              color: const Color.fromARGB(255, 6, 8, 8),
            ),


            const Text('Placeholder ชั่วคราว'), // Placeholder ชั่วคราว
          ],
        ),
      ),
    );
  }
}
