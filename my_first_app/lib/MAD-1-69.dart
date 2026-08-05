import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ปฏิบัติการบทที่ 5 - Layouts'), // อัปเดต title
        backgroundColor: const Color.fromARGB(
          255,
          228,
          5,
          5,
        ), // เปลี่ยนสีตามต้องการ
      ),
      body: Padding(
        child: Row(
          children: <Widget>[
            Expanded(flex: 1, child: Container(color: Colors.red, height: 100)),
            Expanded(flex: 2, child: Container(color: Colors.green, height: 100),),
            Expanded(flex: 1,child: Container(color: Colors.blue, height: 100),
            ),
          ],
        ),

        // คง Padding ไว้สำหรับระยะห่างโดยรวม
        padding: EdgeInsets.all(18.0),

        // child: Row(
        //   // Row สำหรับ Icon และ Text Column
        //   children: <Widget>[
        //     const Icon(Icons.account_circle, size: 50, color: Colors.indigo),
        //     const SizedBox(width: 16),
        //     Expanded(
        //       // ห่อ Column ด้วย Expanded
        //       child: Column(
        //         crossAxisAlignment: CrossAxisAlignment.start,
        //         mainAxisSize: MainAxisSize.min,
        //         children: const <Widget>[
        //           Text(
        //             'Profile',
        //             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        //           ),
        //           SizedBox(height: 4), // เว้นวรรคระหว่าง title และ description
        //           Text('Edit your profile details here'),
        //         ],
        //       ),
        //     ), // สิ้นสุด Expanded
        //   ],
        // ),

        // child: Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceEvenly, // จัดวางไอเท็มในแนวนอนให้มีระยะห่างเท่ากัน
        //   crossAxisAlignment:
        //       CrossAxisAlignment.center ,
        //   children: <Widget>[
        //     Container(color: Colors.red, width: 50, height: 100),
        //     Container(color: Colors.green, width: 100, height: 70),
        //     Container(color: Colors.blue, width: 75, height: 150),
        //   ],
        // ),
      ),
    );
  }
}
