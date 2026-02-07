// import library Flutter สำหรับสร้าง UI
import 'package:flutter/material.dart';
// import ApiService สำหรับเรียก API
import 'package:w3_aphisit/api.service.dart';
// import Product model
import 'package:w3_aphisit/product_model.dart';

// ฟังก์ชันหลักที่รันตอนเปิด app
void main() {
  runApp(const MyApp());
}

// Widget หลักของ app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',  // ชื่อ app
      theme: ThemeData(
        // กำหนดสีหลักของ app
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Mystery shop'),  // หน้าแรกของ app
    );
  }
}

// Widget หน้าหลักที่เป็น StatefulWidget (สามารถเปลี่ยนแปลงสถานะได้)
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;  // ตัวแปรเก็บชื่อหน้า

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// State ของ MyHomePage
class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar ด้านบนของหน้า
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,  // สีพื้นหลัง
        title: Text(widget.title),  // แสดงชื่อหน้า
      ),
      // Body ของหน้า
      body: FutureBuilder<List<Product>>(
        // เรียก API เพื่อดึงข้อมูลสินค้า
        future: ApiService.fetchProduct(),
        // builder จะถูกเรียกเมื่อมีการเปลี่ยนแปลงสถานะของ future
        builder: (context, snapshot) {
          // ถ้ากำลังโหลดข้อมูล แสดง loading indicator
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          // ถ้ามี error แสดงข้อความ error พร้อมรายละเอียด
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  "Error: ${snapshot.error}",
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          // ดึงข้อมูลสินค้าจาก snapshot
          final products = snapshot.data!;

          // แสดงข้อมูลสินค้าในรูปแบบ ListView
          return ListView.builder(
            itemCount: products.length,  // จำนวนรายการ
            // สร้าง widget สำหรับแต่ละรายการ
            itemBuilder: (context, index) {
              final p = products[index];  // ดึงข้อมูลสินค้าตาม index

              // Container สำหรับแต่ละรายการสินค้า
              return Container(
                // เพิ่ม padding รอบๆ
                padding: EdgeInsets.all(10),
                // เพิ่ม margin ระหว่างรายการ
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                // กำหนดสีพื้นหลังและขอบมน
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  // เพิ่มเงา
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                    ),
                  ],
                ),
                // จัดเรียงข้อมูลเป็นแถว
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // แสดงรูปภาพสินค้า
                    Image.network(
                      p.photo,  // URL รูปภาพ
                      width: 100,  // ความกว้าง
                      height: 100,  // ความสูง
                      fit: BoxFit.cover,  // ให้รูปเต็มกรอบ
                    ),
                    SizedBox(width: 10),  // เว้นระยะห่างระหว่างรูปกับข้อความ
                    // ส่วนของข้อมูลสินค้า
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // แสดงชื่อสินค้า
                          Text(
                            p.name,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),  // เว้นระยะห่าง
                          // แสดงราคา
                          Text(
                            'ราคา: ${p.price} บาท',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.green,
                            ),
                          ),
                          SizedBox(height: 5),  // เว้นระยะห่าง
                          // แสดงน้ำหนัก
                          Text(
                            'น้ำหนัก: ${p.weight} กรัม',
                            style: TextStyle(fontSize: 14),
                          ),
                          SizedBox(height: 5),  // เว้นระยะห่าง
                          // แสดงคำอธิบาย
                          Text(
                            p.description,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                            maxLines: 2,  // จำกัดไม่เกิน 2 บรรทัด
                            overflow: TextOverflow.ellipsis,  // ถ้าเกินให้ใส่ ...
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}