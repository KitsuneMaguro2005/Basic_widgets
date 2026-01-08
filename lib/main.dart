import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // ปิดป้าย Debug มุมขวาบน (ตามใจชอบ)
      home: Scaffold(
        // 1. ส่วน AppBar ด้านบน
        appBar: AppBar(
          title: const Text('Basic Widgets'),
          backgroundColor: Colors.blue, // สีตามภาพตัวอย่าง
          foregroundColor: Colors.white, // สีตัวหนังสือ
        ),
        
        // 2. ส่วน Body ตรงกลาง
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // จัดให้อยู่กึ่งกลางแนวตั้ง
            children: [
              // Widget รูปภาพ (ตามที่วงสีแดงในโจทย์)
              Image.asset(
                'assets/ass1.gif',
                width: 300, // กำหนดขนาดตามความเหมาะสม
              ),
              
              const SizedBox(height: 20), // เว้นระยะห่างระหว่างรูปกับข้อความ
              
              // Widget ข้อความ
              const Text(
                'Hello World!',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
        
        // 3. ปุ่ม Floating Action Button ด้านขวาล่าง
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // ใส่คำสั่งเมื่อกดปุ่มที่นี่
            print("Button Clicked");
          },
          backgroundColor: Colors.orange, // สีส้มตามภาพ
          // ปรับรูปร่างให้มีความมนน้อยลงเพื่อให้เหมือนภาพตัวอย่างมากขึ้น (Optional)
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: const Text(
            'Click Me',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.white),
          ),
        ),
      ),
    );
  }
}