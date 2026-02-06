import 'dart:io';

abstract class PhongTro {
  String maSo;
  int soNguoi;
  int soDien;
  int soNuoc;

  PhongTro(this.maSo, this.soNguoi, this.soDien, this.soNuoc);

  double tinhTien();

  void hienThi() {
    print('MS: $maSo | Người: $soNguoi | Điện: $soDien | Nước: $soNuoc | Tổng tiền: ${tinhTien()}');
  }
}

class PhongLoaiA extends PhongTro {
  int soNguoiThan; 

  PhongLoaiA(String ma, int nguoi, int dien, int nuoc, this.soNguoiThan)
      : super(ma, nguoi, dien, nuoc);

  @override
  double tinhTien() {
    return (1400 + 2 * soDien + 8 * soNuoc + 50 * soNguoiThan).toDouble();
  }

  @override
  void hienThi() {
    stdout.write('[Loại A] ');
    super.hienThi();
  }
}

class PhongLoaiB extends PhongTro {
  int giatUi;
  int soMay;

  PhongLoaiB(String ma, int nguoi, int dien, int nuoc, this.giatUi, this.soMay)
      : super(ma, nguoi, dien, nuoc);

  @override
  double tinhTien() => 2000 + 2 * soDien + 8 * soNuoc + giatUi * 5 + soMay * 100;

  @override
  void hienThi() {
    stdout.write('[Loại B] ');
    super.hienThi();
  }
}