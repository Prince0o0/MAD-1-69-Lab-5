import 'package:flutter/material.dart'; // Import ไลบรารี Material ของ Flutter

void main() {
  // จุดเริ่มต้นของแอป Flutter
  runApp(const MyApp()); // บอก Flutter ว่าวิดเจ็ตใดคือรากฐานของแอป
}

// MyApp โดยทั่วไปคือวิดเจ็ตรากฐานของแอปพลิเคชันของคุณ
class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Constructor

  @override
  Widget build(BuildContext context) {
    // เมธอด build() ส่งคืนโครงสร้างต้นไม้วิดเจ็ตสำหรับวิดเจ็ตนี้
    return MaterialApp(
      title: 'Flutter Demo2',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true, // ใช้ Material Design เวอร์ชันล่าสุด
      ),
      home: Scaffold(
        // โครงสร้างหน้าจอพื้นฐาน
        appBar: AppBar(
          title: const Text('Resume'),
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(45),
          
          child: Column(
            children: [
              Row(
                children: [
                  const Text(
                    "ศิริโชติ ตั๋นแก้ว 67315855",
                    style: TextStyle(
                      fontSize: 26.0,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 0, 76, 255),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Text(
                    "ประวัติการศึกษา",
                    style: TextStyle(
                      fontSize: 22.0,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 0, 76, 255),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Text(
                    " มัธยมต้น-มัธยมปลายศึกษาที่โรงเรียนดอนทองวิทยา ปัจจุบันศึกษาอยู่ที่มหาวิทยาลัยนเรศวร คณะวิทยาศาสตร์ สาขาวิทยาการคอมพิวเตอร์ ชั้นปีที่ 3",
                  ),
                ],
              ),
              Row(
                children: [
                  const Text(
                    "ประสบการณ์ทำงานและการทำโครงงาน",
                    style: TextStyle(
                      fontSize: 22.0,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 0, 76, 255),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Text(
                    "ไม่มีประสบการณ์ทำงาน โครงงานที่เคยทำร่วมสร้างLina chatbot ในค่าย Lina dev ในหัวข้อเว็บเกี่ยวกับการศัลยกรรม",
                  ),
                ],
              ),
              Row(
                children: [
                  const Text(
                    "ความสามารถพิเศษ",
                    style: TextStyle(
                      fontSize: 22.0,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 0, 76, 255),
                    ),
                  ),
                ],
              ),
              Row(children: [const Text("ยังหาไม่เจอในตัวเอง")]),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print("FAB Pressed.");
          },
          child: const Icon(Icons.access_alarm),
        ),
      ),
    );
  }
}
