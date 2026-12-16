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
        private GioHangDAL gioHangDAL = new GioHangDAL();
        public BoHoa CurrentBoHoa { get; set; }

        // lấy mã bó hoa đang xem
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

        // tải thông tin chi tiết bó hoa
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

        // tạo sản phẩm giỏ hàng từ bó hoa
        private GioHangItem BuildCurrentFlowerItem(out bool exceededMax)
        {
            exceededMax = false;
            int qty = 1;
            int.TryParse(txtQuantity.Text, out qty);
            if (qty < 1) qty = 1;
            if (qty > GioHangDAL.MaxQuantityPerItem)
            {
                qty = GioHangDAL.MaxQuantityPerItem;
                exceededMax = true;
            }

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

        // thêm vào giỏ hàng
        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            if (Session["User"] == null)
            {
                Response.Redirect("~/Account/Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            var user = (NguoiDung)Session["User"];
            bool exceededInput;
            var item = BuildCurrentFlowerItem(out exceededInput);

            bool wasCapped;
            gioHangDAL.AddOrUpdateItem(user.MaNguoiDung, item.MaBoHoa, item.SoLuong, item.LoiNhanThiep, out wasCapped);
            if (exceededInput || wasCapped)
            {
                Session["CartLimitNotice"] = "Số lượng tối đa cho mỗi bó hoa là 10 bó.";
            }

            Session["Cart"] = gioHangDAL.GetCartByUserId(user.MaNguoiDung);
            Session["CheckoutMode"] = "cart";

            Response.Redirect("~/Cart.aspx");
        }

        // mua ngay bó hoa
        protected void btnBuyNow_Click(object sender, EventArgs e)
        {
            if (Session["User"] == null)
            {
                Response.Redirect("~/Account/Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            bool exceededInput;
            var singleItem = BuildCurrentFlowerItem(out exceededInput);
            Session["BuyNowCart"] = new List<GioHangItem> { singleItem };
            Session["CheckoutMode"] = "buynow";
            Response.Redirect("~/Checkout.aspx");
        }
    }
}