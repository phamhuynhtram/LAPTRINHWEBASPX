using System;
using System.Collections.Generic;

namespace HuynhTramFlowers.Models
{
    public class DonHang
    {
        public int MaDonHang { get; set; }
        public string MaDonHangCode { get; set; }
        public int MaNguoiDung { get; set; }
        public string TenNguoiDat { get; set; }
        public int? MaGiamGia { get; set; }
        public string CodeGiamGia { get; set; }
        public string HoTenNguoiNhan { get; set; }
        public string SoDienThoaiNguoiNhan { get; set; }
        public string DiaChiGiaoHang { get; set; }
        public DateTime NgayGiaoHang { get; set; }
        public string GioGiaoHang { get; set; }
        public string LoiNhanThiep { get; set; }
        public string PhuongThucThanhToan { get; set; }
        public string TrangThaiThanhToan { get; set; }
        public decimal PhiGiaoHang { get; set; }
        public decimal TongTienHang { get; set; }
        public decimal SoTienGiam { get; set; }
        public decimal TongThanhToan { get; set; }
        public string TrangThaiDonHang { get; set; }
        public string GhiChu { get; set; }
        public string LyDoHuy { get; set; }
        public DateTime NgayTao { get; set; }

        public List<ChiTietDonHang> ChiTiet { get; set; }

        public DonHang()
        {
            ChiTiet = new List<ChiTietDonHang>();
        }

        public string TenTrangThaiTiengViet
        {
            get
            {
                switch (TrangThaiDonHang)
                {
                    case "CHO_XAC_NHAN": return "Chờ xác nhận";
                    case "DANG_CAM_HOA": return "Đang cắm hoa";
                    case "DANG_GIAO": return "Đang giao hoa";
                    case "HOAN_TAT": return "Hoàn tất";
                    case "DA_HUY": return "Đã hủy";
                    default: return TrangThaiDonHang;
                }
            }
        }

        public string BadgeClass
        {
            get
            {
                switch (TrangThaiDonHang)
                {
                    case "CHO_XAC_NHAN": return "badge-warning";
                    case "DANG_CAM_HOA": return "badge-info";
                    case "DANG_GIAO": return "badge-primary";
                    case "HOAN_TAT": return "badge-success";
                    case "DA_HUY": return "badge-danger";
                    default: return "badge-secondary";
                }
            }
        }
    }

    public class ChiTietDonHang
    {
        public int MaChiTiet { get; set; }
        public int MaDonHang { get; set; }
        public int MaBoHoa { get; set; }
        public string TenBoHoa { get; set; }
        public string HinhAnh { get; set; }
        public decimal DonGia { get; set; }
        public int SoLuong { get; set; }
        public decimal ThanhTien { get; set; }
        public string LoiNhanThiep { get; set; }
    }
}
