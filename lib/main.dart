import 'package:flutter/material.dart';

// จุดเริ่มต้นของโปรแกรม Flutter
void main() {
  // runApp ใช้สำหรับเริ่มต้นแอป โดยรับ Widget หลักเข้าไป
  runApp(const MyApp());
}

// MyApp เป็น Widget หลักของแอป (Stateless = ไม่มี state เปลี่ยนแปลง)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ชื่อแอป (มีผลในบาง platform เช่น Android task switcher)
      title: 'Flutter Demo',

      // Theme ของแอป (กำหนดสีหลัก)
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),

      // หน้าแรกของแอป (Home screen)
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

// StatefulWidget = Widget ที่มี state เปลี่ยนแปลงได้
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // ตัวแปร title ที่รับเข้ามา
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// class ที่เก็บ state ของ MyHomePage
class _MyHomePageState extends State<MyHomePage> {
  // ตัวแปรเก็บค่าจำนวนครั้งที่กดปุ่ม
  int _counter = 0;

  // ฟังก์ชันเพิ่มค่า counter
  void _incrementCounter() {
    // setState = บอก Flutter ว่ามีการเปลี่ยนแปลง state
    // ทำให้ build() ถูกเรียกใหม่ (UI update)
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar (แถบด้านบน)
      appBar: AppBar(
        // ใช้สีจาก theme
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        // แสดง title ที่ส่งมาจาก widget
        title: Text(widget.title),
      ),

      // เนื้อหาหลักของหน้า
      body: Center(
        child: Column(
          // จัด layout ให้อยู่ตรงกลางแนวตั้ง
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // ข้อความอธิบาย
            const Text('You have pushed the button this many times:'),

            // แสดงค่าของ counter
            Text(
              '$_counter',
              // ใช้ style จาก theme
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),

      // ปุ่มลอย (Floating Action Button)
      floatingActionButton: FloatingActionButton(
        // เมื่อกดจะเรียกฟังก์ชันเพิ่มค่า
        onPressed: _incrementCounter,

        // tooltip (แสดงตอน hover/long press)
        tooltip: 'Increment',

        // ไอคอนเครื่องหมาย +
        child: const Icon(Icons.add),
      ),
    );
  }
}
