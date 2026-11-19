using System;

namespace HuynhTramFlowers.Models
{
    public class TinNhan
    {
        public int MaTinNhan { get; set; }
        public int? MaNguoiDung { get; set; }
        public string HoTenKhach { get; set; }
        public string SdtKhach { get; set; }
        public string NoiDung { get; set; }
        public string PhiaShopTraLoi { get; set; }
        public bool DaXem { get; set; }
        public DateTime NgayGui { get; set; }
    }
}
