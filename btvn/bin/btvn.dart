import 'dart:io';
import 'package:btvn/btvn.dart'; 

class QuanLyHoaDon {
  List<HoaDon> ds = [];

  void nhapDanhSach() {
    print("Nhập số lượng hóa đơn:");
    int n = int.parse(stdin.readLineSync()!);
    for (int i = 0; i < n; i++) {
      print("\nLoại KH (1: Cá nhân, 2: Đại lý C1, 3: Công ty):");
      int loai = int.parse(stdin.readLineSync()!);
      
      stdout.write("Mã KH: "); String ma = stdin.readLineSync()!;
      stdout.write("Tên KH: "); String ten = stdin.readLineSync()!;
      stdout.write("Số lượng: "); int sl = int.parse(stdin.readLineSync()!);
      stdout.write("Giá bán: "); double gia = double.parse(stdin.readLineSync()!);

      HoaDon? hd;
      if (loai == 1) {
        stdout.write("Khoảng cách (km): "); double kc = double.parse(stdin.readLineSync()!);
        hd = KHCaNhan(ma: ma, ten: ten, sl: sl, gia: gia, khoangCach: kc);
      } else if (loai == 2) {
        stdout.write("Năm hợp tác: "); int nam = int.parse(stdin.readLineSync()!);
        hd = DaiLyCap1(ma: ma, ten: ten, sl: sl, gia: gia, namHopTac: nam);
      } else {
        stdout.write("Số nhân viên: "); int snv = int.parse(stdin.readLineSync()!);
        hd = KHCongTy(ma: ma, ten: ten, sl: sl, gia: gia, soNhanVien: snv);
      }

      if (hd.isValid()) ds.add(hd);
      else i--; 
    }
  }

  void xuatDanhSach() => ds.forEach((hd) => hd.hienThi());

  double tongThanhTien() => ds.fold(0, (sum, hd) => sum + hd.tinhThanhTien());

  double tongTroGia() => ds.fold(0, (sum, hd) => sum + hd.tinhTroGia());

  void khachHangMuaNhieuNhat() {
    int maxSL = ds.map((e) => e.soLuong).reduce((a, b) => a > b ? a : b);
    print("\n--- KH MUA NHIỀU NHẤT ---");
    ds.where((e) => e.soLuong == maxSL).forEach((e) => e.hienThi());
  }

  void tongChietKhauKHCongTy() {
    double sum = ds.whereType<KHCongTy>().fold(0, (s, e) => s + e.tinhChietKhau());
    print("\nTổng chiết khấu cho KH Công ty: $sum");
  }

  void sapXep() {
    ds.sort((a, b) {
      int cmp = a.soLuong.compareTo(b.soLuong);
      if (cmp == 0) return b.tinhThanhTien().compareTo(a.tinhThanhTien());
      return cmp;
    });
  }

  void timKiemMaX(String x) {
    var found = ds.where((e) => e.maKH == x);
    if (found.isEmpty) print("Khách hàng lạ");
    else found.forEach((e) => e.hienThi());
  }
}

void main() {
  QuanLyHoaDon ql = QuanLyHoaDon();
  ql.nhapDanhSach();
  
  print("\n--- DANH SÁCH BAN ĐẦU ---");
  ql.xuatDanhSach();

  print("\nTổng tiền hóa đơn: ${ql.tongThanhTien()}");
  print("Tổng tiền trợ giá: ${ql.tongTroGia()}");

  ql.khachHangMuaNhieuNhat();
  ql.tongChietKhauKHCongTy();

  ql.sapXep();
  print("\n--- DANH SÁCH SAU SẮP XẾP ---");
  ql.xuatDanhSach();

  stdout.write("\nNhập mã KH cần tìm: ");
  ql.timKiemMaX(stdin.readLineSync()!);
}