using System;

namespace HuynhTramFlowers.Models
{
    public class DanhMuc
    {
        public int MaDanhMuc { get; set; }
        public string TenDanhMuc { get; set; }
        public string Slug { get; set; }
        public string MoTa { get; set; }
        public string HinhAnh { get; set; }
        public int ThuTu { get; set; }
        public bool TrangThai { get; set; }
        public int SoLuongBoHoa { get; set; }
    }
}
