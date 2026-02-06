import 'dart:io';

abstract class MonHoc {
  String maMon;
  String tenMon;
  int soTinChi;

  MonHoc(this.maMon, this.tenMon, this.soTinChi);

  double tinhDTB();

  String quyDoiHe4() {
    double dtb = tinhDTB();
    if (dtb >= 8.5) return 'A';
    if (dtb >= 7.0) return 'B';
    if (dtb >= 5.5) return 'C';
    if (dtb >= 4.0) return 'D';
    return 'F';
  }

  void hienThi() {
    print('[$maMon] $tenMon | TC: $soTinChi | DTB: ${tinhDTB().toStringAsFixed(2)} | Hệ 4: ${quyDoiHe4()}');
  }
}

class LyThuyet extends MonHoc {
  double diemTieuLuan, diemCuoiKy;

  LyThuyet(String ma, String ten, int tc, this.diemTieuLuan, this.diemCuoiKy) 
      : super(ma, ten, tc);

  @override
  double tinhDTB() => diemTieuLuan * 0.3 + diemCuoiKy * 0.7;
}

class ThucHanh extends MonHoc {
  List<double> diemKiemTra;

  ThucHanh(String ma, String ten, int tc, this.diemKiemTra) : super(ma, ten, tc);

  @override
  double tinhDTB() => diemKiemTra.reduce((a, b) => a + b) / diemKiemTra.length;
}

class DoAn extends MonHoc {
  double gvhd, gvpb;

  DoAn(String ma, String ten, int tc, this.gvhd, this.gvpb) : super(ma, ten, tc);

  @override
  double tinhDTB() => (gvhd + gvpb) / 2;
}