import 'dart:io';

abstract class HoaDon {
  String maKH;
  String tenKH;
  int soLuong;
  double giaBan;

  HoaDon({this.maKH = '', this.tenKH = '', this.soLuong = 0, this.giaBan = 0.0});

  // Kiểm tra tính hợp lệ của dữ liệu
  bool isValid() {
    RegExp reg = RegExp(r'^KH\d{4}$');
    if (!reg.hasMatch(maKH)) {
      print("Lỗi: Mã KH phải là KHxxxx (ví dụ KH0002)");
      return false;
    }
    if (tenKH.isEmpty) {
      print("Lỗi: Tên khách hàng không được để trống");
      return false;
    }
    if (soLuong <= 0 || giaBan <= 0) {
      print("Lỗi: Số lượng và giá bán phải > 0");
      return false;
    }
    return true;
  }

  double tinhChietKhau();
  double tinhTroGia() => 0.0; // Mặc định không có trợ giá

  double tinhThanhTien() {
    double thueVAT = (soLuong * giaBan) * 0.1;
    return (soLuong * giaBan) - tinhChietKhau() + thueVAT;
  }

  void hienThi() {
    print('[$maKH] $tenKH | SL: $soLuong | Giá: $giaBan | CK: ${tinhChietKhau()} | TG: ${tinhTroGia()} | Thành tiền: ${tinhThanhTien()}');
  }
}

// 1. Khách hàng cá nhân
class KHCaNhan extends HoaDon {
  double khoangCach;

  KHCaNhan({String ma = '', String ten = '', int sl = 0, double gia = 0.0, this.khoangCach = 0.0})
      : super(maKH: ma, tenKH: ten, soLuong: sl, giaBan: gia);

  @override
  double tinhChietKhau() {
    double ck = (soLuong < 3) ? 0 : (soLuong * giaBan * 0.05);
    if (khoangCach < 10) ck += (soLuong * 50000);
    return ck;
  }

  @override
  double tinhTroGia() {
    double tg = giaBan * 0.02;
    if (soLuong > 2) tg += 100000;
    return tg;
  }
}

// 2. Đại lý cấp 1
class DaiLyCap1 extends HoaDon {
  int namHopTac;

  DaiLyCap1({String ma = '', String ten = '', int sl = 0, double gia = 0.0, this.namHopTac = 0})
      : super(maKH: ma, tenKH: ten, soLuong: sl, giaBan: gia);

  @override
  double tinhChietKhau() {
    double phanTram = 0.30;
    if (namHopTac > 5) {
      phanTram += (namHopTac * 0.01);
      if (phanTram > 0.35) phanTram = 0.35;
    }
    return soLuong * giaBan * phanTram;
  }
}

// 3. Khách hàng là công ty
class KHCongTy extends HoaDon {
  int soNhanVien;

  KHCongTy({String ma = '', String ten = '', int sl = 0, double gia = 0.0, this.soNhanVien = 0})
      : super(maKH: ma, tenKH: ten, soLuong: sl, giaBan: gia);

  @override
  double tinhChietKhau() {
    double phanTram = 0.0;
    if (soNhanVien > 5000) phanTram = 0.07;
    else if (soNhanVien > 1000) phanTram = 0.05;
    return soLuong * giaBan * phanTram;
  }

  @override
  double tinhTroGia() => giaBan - 120000 > 0 ? 120000.0 : 0.0;
}