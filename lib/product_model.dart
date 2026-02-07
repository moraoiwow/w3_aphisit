// คลาส Product สำหรับเก็บข้อมูลสินค้า
class Product {
  // ประกาศตัวแปรสำหรับเก็บข้อมูลสินค้า (ต้องมีค่าเสมอ ไม่เป็น null)
  final String id;              // รหัสสินค้า
  final String name;            // ชื่อสินค้า
  final String photo;           // URL รูปภาพสินค้า
  final String price;           // ราคาสินค้า
  final String weight;          // น้ำหนักสินค้า
  final String description;     // คำอธิบายสินค้า

  // Constructor สำหรับสร้าง object Product (ต้องส่งค่าทุกฟิลด์)
  Product({
    required this.id,
    required this.name,
    required this.photo,
    required this.price,
    required this.weight,
    required this.description,
  });

  // Factory method สำหรับแปลงข้อมูล JSON จาก API เป็น object Product
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      // ดึงค่าจาก JSON และแปลงเป็น String ถ้าเป็น null ให้ใส่ค่าเริ่มต้น
      id: json['id']?.toString() ?? '',                       // ดึงค่า id จาก JSON
      name: json['name']?.toString() ?? 'ไม่มีชื่อ',          // ดึงค่า name จาก JSON
      photo: json['photo']?.toString() ?? '',                 // ดึงค่า photo จาก JSON
      price: json['price']?.toString() ?? '0',                // ดึงค่า price จาก JSON
      weight: json['weight']?.toString() ?? '0',              // ดึงค่า weight จาก JSON
      description: json['description']?.toString() ?? 'ไม่มีรายละเอียด',   // ดึงค่า description จาก JSON
    );
  }
}