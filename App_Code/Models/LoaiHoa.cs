using System;

namespace HuynhTramFlowers.Models
{
    public class LoaiHoa
    {
        public int MaLoaiHoa { get; set; }
        public string TenLoaiHoa { get; set; }
        public string TenKhoaHoc { get; set; }
        public string YNghia { get; set; }
        public string MauSacChinh { get; set; }
        public string HuongDanBaoQuanRieng { get; set; }
        public string HinhAnh { get; set; }
        // Dùng khi hiển thị trong chi tiết bó hoa
        public int SoLuongCanh { get; set; }
        public string VaiTroHoa { get; set; }
    }
}
