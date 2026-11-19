using System;

namespace HuynhTramFlowers.Models
{
    public class BaiViet
    {
        public int MaBaiViet { get; set; }
        public string TieuDe { get; set; }
        public string Slug { get; set; }
        public int? MaLoaiHoa { get; set; }
        public string TenLoaiHoa { get; set; }
        public string TomTat { get; set; }
        public string NoiDung { get; set; }
        public string HinhAnh { get; set; }
        public int LuotXem { get; set; }
        public DateTime NgayTao { get; set; }
    }
}
