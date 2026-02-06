import 'dart:io';
import 'package:bai2/bai2.dart';

void main() {
  List<MonHoc> danhSach = [];

  // --- 1. ĐỌC NỘI DUNG TỪ FILE MONHOC.TXT ---
  print("--- ĐANG ĐỌC DỮ LIỆU TỪ FILE ---");
  try {
    File file = File('monhoc.txt');
    if (file.existsSync()) {
      List<String> lines = file.readAsLinesSync();
      for (var line in lines) {
        if (line.trim().isEmpty) continue;
        var data = line.split('#');
        
        String ma = data[0];
        String ten = data[1];
        int tc = int.parse(data[2]);
        int loai = int.parse(data[3]);

        if (loai == 1) {
          danhSach.add(LyThuyet(ma, ten, tc, double.parse(data[4]), double.parse(data[5])));
        } else if (loai == 2) {
          danhSach.add(ThucHanh(ma, ten, tc, [
            double.parse(data[4]),
            double.parse(data[5]),
            double.parse(data[6])
          ]));
        } else if (loai == 3) {
          danhSach.add(DoAn(ma, ten, tc, double.parse(data[4]), double.parse(data[5])));
        }
      }
      print("Đã tải ${danhSach.length} môn học từ file.\n");
    } else {
      print("Cảnh báo: Không tìm thấy file monhoc.txt. Bắt đầu với danh sách rỗng.\n");
    }
  } catch (e) {
    print("Lỗi đọc file: $e\n");
  }

  // --- 2. NHẬP BỔ SUNG TỪ BÀN PHÍM ---
  stdout.write("Bạn có muốn nhập thêm môn học thủ công không? (y/n): ");
  String? choice = stdin.readLineSync()?.toLowerCase();
  
  if (choice == 'y') {
    stdout.write("Nhập số lượng môn học cần thêm: ");
    int n = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;

    for (int i = 0; i < n; i++) {
      print("\nNhập thông tin môn bổ sung thứ ${i + 1}:");
      stdout.write("Mã môn: "); String ma = stdin.readLineSync()!;
      stdout.write("Tên môn: "); String ten = stdin.readLineSync()!;
      stdout.write("Số tín chỉ: "); int tc = int.parse(stdin.readLineSync()!);
      stdout.write("Loại môn (1: Lý thuyết, 2: Thực hành, 3: Đồ án): ");
      int loai = int.parse(stdin.readLineSync()!);

      if (loai == 1) {
        stdout.write("Điểm tiểu luận: "); double tl = double.parse(stdin.readLineSync()!);
        stdout.write("Điểm cuối kỳ: "); double ck = double.parse(stdin.readLineSync()!);
        danhSach.add(LyThuyet(ma, ten, tc, tl, ck));
      } else if (loai == 2) {
        List<double> diem = [];
        for (int j = 1; j <= 3; j++) {
          stdout.write("Điểm KT $j: "); 
          diem.add(double.parse(stdin.readLineSync()!));
        }
        danhSach.add(ThucHanh(ma, ten, tc, diem));
      } else {
        stdout.write("Điểm GVHD: "); double gvhd = double.parse(stdin.readLineSync()!);
        stdout.write("Điểm GVPB: "); double gvpb = double.parse(stdin.readLineSync()!);
        danhSach.add(DoAn(ma, ten, tc, gvhd, gvpb));
      }
    }
  }

  if (danhSach.isEmpty) {
    print("Danh sách trống. Kết thúc chương trình.");
    return;
  }

  // --- 3. XUẤT DANH SÁCH ---
  print("\n--- DANH SÁCH MÔN HỌC HIỆN TẠI ---");
  danhSach.forEach((m) => m.hienThi());

  // --- 4. KIỂM TRA SẮP XẾP TĂNG DẦN THEO TÊN ---
  bool isSorted = true;
  for (int i = 0; i < danhSach.length - 1; i++) {
    if (danhSach[i].tenMon.compareTo(danhSach[i+1].tenMon) > 0) {
      isSorted = false;
      break;
    }
  }
  print("\nDanh sách có được sắp xếp tăng dần theo tên? ${isSorted ? "CÓ" : "KHÔNG"}");

  // --- 5. SẮP XẾP TĂNG DẦN THEO SỐ TÍN CHỈ ---
  danhSach.sort((a, b) => a.soTinChi.compareTo(b.soTinChi));
  print("\n--- DANH SÁCH TĂNG DẦN THEO TÍN CHỈ ---");
  danhSach.forEach((m) => m.hienThi());

  // --- 6. MÔN HỌC CÓ SỐ TÍN CHỈ CAO NHẤT ---
  int maxTC = danhSach.map((m) => m.soTinChi).reduce((a, b) => a > b ? a : b);
  print("\n--- CÁC MÔN CÓ SỐ TÍN CHỈ CAO NHẤT ($maxTC) ---");
  danhSach.where((m) => m.soTinChi == maxTC).forEach((m) => m.hienThi());

  // --- 7. TÌM KIẾM/THÊM MÔN HỌC ---
  stdout.write("\nNhập tên môn cần tìm: ");
  String findTen = stdin.readLineSync()!;
  var found = danhSach.where((m) => m.tenMon.toLowerCase() == findTen.toLowerCase());
  
  if (found.isEmpty) {
    print("Không tìm thấy! Đã thêm môn ảo vào cuối danh sách.");
    danhSach.add(LyThuyet("NEW", findTen, 3, 0.0, 0.0));
  } else {
    print("Thông tin môn tìm thấy:");
    found.forEach((m) => m.hienThi());
  }

  // --- 8. TÍNH SỐ TÍN CHỈ TRUNG BÌNH ---
  double avgTC = danhSach.fold(0, (prev, m) => prev + m.soTinChi) / danhSach.length;
  print("\n=> Số tín chỉ trung bình của cả danh sách: ${avgTC.toStringAsFixed(2)}");
}