// import library สำหรับแปลง JSON
import 'dart:convert';
// import model Product ที่เราสร้างไว้
import 'package:w3_aphisit/product_model.dart';
// import package http สำหรับเรียก API
import 'package:http/http.dart' as http;

// คลาส ApiService สำหรับจัดการการเรียก API
class ApiService {

  // Method สำหรับดึงข้อมูลสินค้าจาก API (แบบ async เพราะต้องรอข้อมูล)
  static Future<List<Product>> fetchProduct() async {
    // เรียก API ด้วย GET method โดยใช้ URL ของ mockapi.io
    final response = await http.get(
        Uri.parse("https://696b03e8624d7ddccaa007f2.mockapi.io/product")
    );

    // ตรวจสอบว่า response สำเร็จหรือไม่ (status code 200 = สำเร็จ)
    if (response.statusCode == 200) {
      // แปลง response body (JSON string) เป็น List
      final List data = jsonDecode(response.body);
      // แปลงแต่ละ item ใน List เป็น Product object แล้วส่งกลับเป็น List<Product>
      return data.map((e) => Product.fromJson(e)).toList();
    } else {
      // ถ้า API ไม่สำเร็จ ให้ throw Exception
      throw Exception('โหลดข้อมูลไม่สำเร็จ');
    }
  }
}