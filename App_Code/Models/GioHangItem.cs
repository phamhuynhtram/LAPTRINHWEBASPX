using System;

namespace HuynhTramFlowers.Models
{
    [Serializable]
    public class GioHangItem
    {
        public int MaBoHoa { get; set; }
        public string TenBoHoa { get; set; }
        public string Slug { get; set; }
        public string HinhAnh { get; set; }
        public decimal DonGia { get; set; }
        public int SoLuong { get; set; }
        public string LoiNhanThiep { get; set; }
        public decimal ThanhTien
        {
            get { return DonGia * SoLuong; }
        }
    }
}
