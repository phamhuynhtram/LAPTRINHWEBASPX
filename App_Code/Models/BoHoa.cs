using System;
using System.Collections.Generic;

namespace HuynhTramFlowers.Models
{
    public class BoHoa
    {
        public int MaBoHoa { get; set; }
        public int MaDanhMuc { get; set; }
        public string TenDanhMuc { get; set; }
        public string TenBoHoa { get; set; }
        public string Slug { get; set; }
        public string MoTaNgan { get; set; }
        public string MoTaChiTiet { get; set; }
        public string YNghiaTongThe { get; set; }
        public decimal GiaGoc { get; set; }
        public decimal? GiaKhuyenMai { get; set; }
        public string HinhAnhChinh { get; set; }
        public string Nhan { get; set; }
        public string KichThuoc { get; set; }
        public string DipPhuHop { get; set; }
        public string HuongDanBaoQuan { get; set; }
        public int SoLuongTon { get; set; }
        public int SoLuotXem { get; set; }
        public int SoLuotBan { get; set; }
        public bool DaXoa { get; set; }
        public DateTime NgayTao { get; set; }

        public decimal GiaHienTai
        {
            get { return (GiaKhuyenMai.HasValue && GiaKhuyenMai.Value > 0) ? GiaKhuyenMai.Value : GiaGoc; }
        }

        public bool CoGiamGia
        {
            get { return GiaKhuyenMai.HasValue && GiaKhuyenMai.Value > 0 && GiaKhuyenMai.Value < GiaGoc; }
        }

        public int PhanTramGiamGia
        {
            get { return CoGiamGia ? (int)Math.Round((1.0 - (double)GiaKhuyenMai.Value / (double)GiaGoc) * 100) : 0; }
        }

        public List<LoaiHoa> DanhSachLoaiHoa { get; set; }
        public List<string> DanhSachHinhAnh { get; set; }

        public BoHoa()
        {
            DanhSachLoaiHoa = new List<LoaiHoa>();
            DanhSachHinhAnh = new List<string>();
        }
    }
}
