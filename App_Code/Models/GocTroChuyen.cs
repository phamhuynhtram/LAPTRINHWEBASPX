using System;
using System.Collections.Generic;

namespace HuynhTramFlowers.Models
{
    public class BaiDang
    {
        public int MaBaiDang { get; set; }
        public int MaNguoiDung { get; set; }
        public string TenNguoiDang { get; set; }
        public string AnhNguoiDang { get; set; }
        public string TieuDe { get; set; }
        public string NoiDung { get; set; }
        public string HinhAnh { get; set; }
        public int SoLuotThich { get; set; }
        public bool DaThich { get; set; }
        public bool TrangThaiDuyet { get; set; }
        public DateTime NgayTao { get; set; }
        public List<BinhLuan> DanhSachBinhLuan { get; set; }

        public BaiDang()
        {
            DanhSachBinhLuan = new List<BinhLuan>();
        }
    }

    public class BinhLuan
    {
        public int MaBinhLuan { get; set; }
        public int MaBaiDang { get; set; }
        public int MaNguoiDung { get; set; }
        public string TenNguoiBinhLuan { get; set; }
        public string NoiDung { get; set; }
        public DateTime NgayBinhLuan { get; set; }
    }
}
