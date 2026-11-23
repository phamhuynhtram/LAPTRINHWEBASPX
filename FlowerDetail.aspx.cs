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

        private int ResolveFlowerId()
        {
            int id = 0;

            if (Request.QueryString["id"] != null && int.TryParse(Request.QueryString["id"], out id) && id > 0)
            {
                return id;
            }

            if (ViewState["CurrentBoHoaId"] != null)
            {
                return Convert.ToInt32(ViewState["CurrentBoHoaId"]);
            }

            if (Session["LastViewingFlowerId"] != null)
            {
                return Convert.ToInt32(Session["LastViewingFlowerId"]);
            }

            return 0;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            int id = ResolveFlowerId();
            if (id <= 0)
            {
                Response.Redirect("~/Flowers.aspx");
                return;
            }

            CurrentBoHoa = boHoaDAL.GetById(id);
            if (CurrentBoHoa == null)
            {
                Response.Redirect("~/Flowers.aspx");
                return;
            }

            ViewState["CurrentBoHoaId"] = id;
            Session["LastViewingFlowerId"] = id;

            if (!IsPostBack)
            {
                Page.Title = CurrentBoHoa.TenBoHoa;
                litBreadcrumbCat.Text = CurrentBoHoa.TenDanhMuc;
                litBreadcrumbName.Text = CurrentBoHoa.TenBoHoa;

                rptStems.DataSource = CurrentBoHoa.DanhSachLoaiHoa;
                rptStems.DataBind();

                rptFlowerThumbs.DataSource = CurrentBoHoa.DanhSachLoaiHoa;
                rptFlowerThumbs.DataBind();

                var related = boHoaDAL.GetRelated(CurrentBoHoa.MaDanhMuc, CurrentBoHoa.MaBoHoa, 4);
                if (related != null && related.Count > 4)
                {
                    related = related.GetRange(0, 4);
                }

                rptRelated.DataSource = related;
                rptRelated.DataBind();
            }
        }

        private GioHangItem BuildCurrentFlowerItem()
        {
            int qty = 1;
            int.TryParse(txtQuantity.Text, out qty);
            if (qty < 1) qty = 1;
            if (qty > 50) qty = 50;

            return new GioHangItem
            {
                MaBoHoa = CurrentBoHoa.MaBoHoa,
                TenBoHoa = CurrentBoHoa.TenBoHoa,
                HinhAnh = CurrentBoHoa.HinhAnhChinh,
                DonGia = CurrentBoHoa.GiaHienTai,
                SoLuong = qty,
                LoiNhanThiep = txtCardMessage.Text.Trim()
            };
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            if (Session["User"] == null)
            {
                Response.Redirect("~/Account/Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            var item = BuildCurrentFlowerItem();
            var cart = Session["Cart"] as List<GioHangItem>;
            if (cart == null) cart = new List<GioHangItem>();

            var existing = cart.Find(x => x.MaBoHoa == item.MaBoHoa);
            if (existing != null)
            {
                existing.SoLuong += item.SoLuong;
                if (!string.IsNullOrEmpty(item.LoiNhanThiep))
                    existing.LoiNhanThiep = item.LoiNhanThiep;
            }
            else
            {
                cart.Add(item);
            }

            Session["Cart"] = cart;
            Session["CheckoutMode"] = "cart";
            Response.Redirect("~/Cart.aspx");
        }

        protected void btnBuyNow_Click(object sender, EventArgs e)
        {
            if (Session["User"] == null)
            {
                Response.Redirect("~/Account/Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            var singleItem = BuildCurrentFlowerItem();
            Session["BuyNowCart"] = new List<GioHangItem> { singleItem };
            Session["CheckoutMode"] = "buynow";
            Response.Redirect("~/Checkout.aspx");
        }
    }
}