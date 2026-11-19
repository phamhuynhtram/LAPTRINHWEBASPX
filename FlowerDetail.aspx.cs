using System;
using System.Collections.Generic;
using System.Web.UI;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public partial class FlowerDetail : Page
    {
        private BoHoaDAL boHoaDAL = new BoHoaDAL();
        public BoHoa CurrentBoHoa { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            int id = 0;
            if (Request.QueryString["id"] != null)
            {
                int.TryParse(Request.QueryString["id"], out id);
            }

            if (id <= 0)
            {
                // Fallback nếu không truyền id thì lấy bó hoa đầu tiên
                id = 1;
            }

            CurrentBoHoa = boHoaDAL.GetById(id);
            if (CurrentBoHoa == null)
            {
                Response.Redirect("~/Flowers.aspx");
                return;
            }

            if (!IsPostBack)
            {
                Title = CurrentBoHoa.TenBoHoa;
                litBreadcrumbCat.Text = CurrentBoHoa.TenDanhMuc;
                litBreadcrumbName.Text = CurrentBoHoa.TenBoHoa;

                // Load stems (các loài hoa cấu thành)
                rptStems.DataSource = CurrentBoHoa.DanhSachLoaiHoa;
                rptStems.DataBind();

                // Load gallery
                if (CurrentBoHoa.DanhSachHinhAnh.Count > 1)
                {
                    rptGalleryThumbs.DataSource = CurrentBoHoa.DanhSachHinhAnh;
                    rptGalleryThumbs.DataBind();
                }

                // Load related
                var related = boHoaDAL.GetRelated(CurrentBoHoa.MaDanhMuc, CurrentBoHoa.MaBoHoa, 4);
                rptRelated.DataSource = related;
                rptRelated.DataBind();
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            // Kiểm tra phân quyền: Khách vãng lai không được thêm giỏ
            if (Session["User"] == null)
            {
                string returnUrl = Request.RawUrl;
                ScriptManager.RegisterStartupScript(this, GetType(), "promptLogin", "promptLogin('" + ResolveUrl(returnUrl) + "');", true);
                return;
            }

            AddToCartAndRedirect(false);
        }

        protected void btnBuyNow_Click(object sender, EventArgs e)
        {
            // Kiểm tra phân quyền: Khách vãng lai không được đặt hàng
            if (Session["User"] == null)
            {
                string returnUrl = Request.RawUrl;
                ScriptManager.RegisterStartupScript(this, GetType(), "promptLogin", "promptLogin('" + ResolveUrl(returnUrl) + "');", true);
                return;
            }

            AddToCartAndRedirect(true);
        }

        private void AddToCartAndRedirect(bool isBuyNow)
        {
            int qty = 1;
            int.TryParse(txtQuantity.Text, out qty);
            if (qty < 1) qty = 1;

            string note = txtCardMessage.Text.Trim();

            List<GioHangItem> cart = Session["Cart"] as List<GioHangItem>;
            if (cart == null)
            {
                cart = new List<GioHangItem>();
            }

            var existing = cart.Find(item => item.MaBoHoa == CurrentBoHoa.MaBoHoa);
            if (existing != null)
            {
                existing.SoLuong += qty;
                if (!string.IsNullOrEmpty(note))
                {
                    existing.LoiNhanThiep = note;
                }
            }
            else
            {
                cart.Add(new GioHangItem
                {
                    MaBoHoa = CurrentBoHoa.MaBoHoa,
                    TenBoHoa = CurrentBoHoa.TenBoHoa,
                    Slug = CurrentBoHoa.Slug,
                    HinhAnh = CurrentBoHoa.HinhAnhChinh,
                    DonGia = CurrentBoHoa.GiaHienTai,
                    SoLuong = qty,
                    LoiNhanThiep = note
                });
            }

            Session["Cart"] = cart;

            // Cập nhật Master Page cart count
            SiteMaster master = Master as SiteMaster;
            if (master != null)
            {
                master.UpdateCartCount();
            }

            if (isBuyNow)
            {
                Response.Redirect("~/Checkout.aspx");
            }
            else
            {
                Response.Redirect("~/Cart.aspx");
            }
        }
    }
}
