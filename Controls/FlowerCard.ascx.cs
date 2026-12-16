using System;
using System.Web.UI;

namespace HuynhTramFlowers.Controls
{
    public partial class FlowerCard : UserControl
    {
        public int MaBoHoa { get; set; }
        public string TenBoHoa { get; set; }
        public string Slug { get; set; }
        public string HinhAnh { get; set; }
        public decimal GiaGoc { get; set; }
        public decimal? GiaKhuyenMai { get; set; }
        public string Nhan { get; set; }
        public string MoTaNgan { get; set; }
        public string SoLoaiHoaText { get; set; }

        public decimal GiaHienTai { get { return (GiaKhuyenMai.HasValue && GiaKhuyenMai.Value > 0) ? GiaKhuyenMai.Value : GiaGoc; } }
        public bool CoGiamGia { get { return GiaKhuyenMai.HasValue && GiaKhuyenMai.Value > 0 && GiaKhuyenMai.Value < GiaGoc; } }
        public string DetailUrl { get { return ResolveUrl("~/FlowerDetail.aspx?id=" + MaBoHoa); } }

        // hiển thị nhãn bó hoa
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(Nhan))
            {
                phLeftBadge.Visible = true;
                litLeftBadge.Text = Nhan.ToUpper();
            }
            else
            {
                phLeftBadge.Visible = false;
            }
        }
    }
}
