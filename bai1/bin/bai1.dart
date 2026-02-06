import 'dart:io';
import 'package:bai1/bai1.dart'; 

void main() {
  List<PhongTro> danhSach = [];

  // 1. Đọc nội dung file phongthue.txt
  try {
    File file = File('phongthue.txt');
    List<String> lines = file.readAsLinesSync();

    for (var line in lines) {
      var data = line.split('#');
      if (data[0].startsWith('A')) {
        danhSach.add(PhongLoaiA(data[0], int.parse(data[1]), int.parse(data[2]),
            int.parse(data[3]), int.parse(data[4])));
      } else if (data[0].startsWith('B')) {
        danhSach.add(PhongLoaiB(data[0], int.parse(data[1]), int.parse(data[2]),
            int.parse(data[3]), int.parse(data[4]), int.parse(data[5])));
      }
    }
  } catch (e) {
    print('Lỗi đọc file: $e');
    return;
  }

  // 2. In ra màn hình thông tin các phòng
  print('\n--- DANH SÁCH PHÒNG THUÊ ---');
  danhSach.forEach((p) => p.hienThi());

  // 3. In danh sách phòng có người thuê > 2
  print('\n--- PHÒNG CÓ TRÊN 2 NGƯỜI ---');
  danhSach.where((p) => p.soNguoi > 2).forEach((p) => p.hienThi());

  // 4. Tính tổng tiền phòng thu được
  double tongTien = danhSach.fold(0, (sum, p) => sum + p.tinhTien());
  print('\n=> Tổng tiền thu được: $tongTien');

  // 5. Sắp xếp danh sách giảm dần theo số điện tiêu thụ
  danhSach.sort((a, b) => b.soDien.compareTo(a.soDien));
  print('\n--- DANH SÁCH SAU KHI SẮP XẾP (ĐIỆN GIẢM DẦN) ---');
  danhSach.forEach((p) => p.hienThi());

  // 6. In ra màn hình danh sách phòng loại A
  print('\n--- DANH SÁCH PHÒNG LOẠI A ---');
  danhSach.whereType<PhongLoaiA>().forEach((p) => p.hienThi());
}