using System;

namespace HuynhTramFlowers.Models
{
    public class MaGiamGia
    {
        public int MaGiamGiaId { get; set; }
        public string Code { get; set; }
        public string MoTa { get; set; }
        public int PhanTramGiam { get; set; }
        public decimal SoTienGiamToiDa { get; set; }
        public decimal DonHangToiThieu { get; set; }
        public int SoLuong { get; set; }
        public int DaDung { get; set; }
        public DateTime NgayBatDau { get; set; }
        public DateTime NgayKetThuc { get; set; }
        public bool TrangThai { get; set; }
        public int SoLuongConLai { get { return SoLuong - DaDung; } }
    }
}
