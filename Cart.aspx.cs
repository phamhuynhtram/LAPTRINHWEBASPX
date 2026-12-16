using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public partial class Cart : Page
    {
        private MaGiamGiaDAL maGiamGiaDAL = new MaGiamGiaDAL();
        private GioHangDAL gioHangDAL = new GioHangDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            Session["CheckoutMode"] = "cart";

            if (!IsPostBack)
            {
                if (Session["User"] != null)
                {
                    var user = (NguoiDung)Session["User"];
                    Session["Cart"] = gioHangDAL.GetCartByUserId(user.MaNguoiDung);
                }

                if (Session["VoucherCode"] != null)
                {
                    txtVoucherCode.Text = Session["VoucherCode"].ToString();
                }

                if (Session["CartLimitNotice"] != null)
                {
                    string notice = Session["CartLimitNotice"].ToString();
                    Session["CartLimitNotice"] = null;
                    ShowCartLimitToast(notice);
                }

                BindCart();
            }
        }

        private void ShowCartLimitToast(string message)
        {
            string safeMsg = (message ?? "Số lượng tối đa cho mỗi bó hoa là 10 bó.").Replace("'", "\\'");
            string script = "window.addEventListener('load', function(){ if(typeof showToast==='function'){ showToast('" + safeMsg + "', true); } });";
            ScriptManager.RegisterStartupScript(this, GetType(), "cartMaxQtyToast_" + Guid.NewGuid().ToString("N"), script, true);
        }

        // hiển thị danh sách giỏ hàng
        private void BindCart()
        {
            var cart = Session["Cart"] as List<GioHangItem>;
            if (cart == null || cart.Count == 0)
            {
                pnlCartHasItems.Visible = false;
                pnlCartEmpty.Visible = true;
            }
            else
            {
                pnlCartHasItems.Visible = true;
                pnlCartEmpty.Visible = false;
                rptCart.DataSource = cart;
                rptCart.DataBind();
                CalculateSummary(cart);
            }

            SiteMaster master = Master as SiteMaster;
            if (master != null)
            {
                master.UpdateCartCount();
            }
        }

        // tính tổng tiền giỏ hàng
        private void CalculateSummary(List<GioHangItem> cart)
        {
            decimal subTotal = 0;
            foreach (var item in cart)
            {
                subTotal += item.ThanhTien;
            }

            decimal discount = 0;
            if (Session["DiscountAmount"] != null)
            {
                discount = (decimal)Session["DiscountAmount"];
            }

            if (discount > subTotal) discount = subTotal;
            decimal total = subTotal - discount;

            litSubTotal.Text = string.Format("{0:#,##0} đ", subTotal);
            litDiscount.Text = string.Format("{0:#,##0} đ", discount);
            litTotal.Text = string.Format("{0:#,##0} đ", total);
        }

        // cập nhật số lượng hoặc xóa sản phẩm
        protected void rptCart_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int flowerId = Convert.ToInt32(e.CommandArgument);
            var cart = Session["Cart"] as List<GioHangItem>;
            if (cart == null) return;

            var item = cart.Find(i => i.MaBoHoa == flowerId);
            if (item == null) return;

            NguoiDung user = Session["User"] as NguoiDung;

            if (e.CommandName == "Increase")
            {
                if (item.SoLuong >= GioHangDAL.MaxQuantityPerItem)
                {
                    item.SoLuong = GioHangDAL.MaxQuantityPerItem;
                    if (user != null) gioHangDAL.SetItemQuantity(user.MaNguoiDung, flowerId, item.SoLuong);
                    ShowCartLimitToast("Số lượng tối đa cho mỗi bó hoa là 10 bó.");
                }
                else
                {
                    item.SoLuong++;
                    if (user != null) gioHangDAL.SetItemQuantity(user.MaNguoiDung, flowerId, item.SoLuong);
                }
            }
            else if (e.CommandName == "Decrease")
            {
                if (item.SoLuong > 1)
                {
                    item.SoLuong--;
                    if (user != null) gioHangDAL.SetItemQuantity(user.MaNguoiDung, flowerId, item.SoLuong);
                }
                else
                {
                    cart.Remove(item);
                    if (user != null) gioHangDAL.RemoveItem(user.MaNguoiDung, flowerId);
                }
            }
            else if (e.CommandName == "Remove")
            {
                cart.Remove(item);
                if (user != null) gioHangDAL.RemoveItem(user.MaNguoiDung, flowerId);
            }

            if (user != null)
            {
                cart = gioHangDAL.GetCartByUserId(user.MaNguoiDung);
            }

            Session["Cart"] = cart;
            BindCart();
        }

        // xóa toàn bộ giỏ hàng
        protected void btnClearCart_Click(object sender, EventArgs e)
        {
            if (Session["User"] != null)
            {
                var user = (NguoiDung)Session["User"];
                gioHangDAL.ClearCart(user.MaNguoiDung);
            }

            Session["Cart"] = null;
            Session["DiscountAmount"] = null;
            Session["VoucherCode"] = null;
            Session["VoucherId"] = null;
            BindCart();
        }

        // áp dụng mã giảm giá
        protected void btnApplyVoucher_Click(object sender, EventArgs e)
        {
            var cart = Session["Cart"] as List<GioHangItem>;
            if (cart == null || cart.Count == 0) return;

            decimal subTotal = 0;
            foreach (var item in cart) subTotal += item.ThanhTien;

            string code = txtVoucherCode.Text.Trim();
            if (string.IsNullOrEmpty(code))
            {
                lblVoucherMsg.CssClass = "small mt-1 d-block text-danger";
                lblVoucherMsg.Text = "Vui lòng nhập mã ưu đãi!";
                return;
            }

            var result = maGiamGiaDAL.CheckAndApply(code, subTotal);
            bool valid = result.Item1;
            decimal discount = result.Item2;
            string msg = result.Item3;
            int? voucherId = result.Item4;

            if (valid)
            {
                Session["DiscountAmount"] = discount;
                Session["VoucherCode"] = code;
                Session["VoucherId"] = voucherId;
                lblVoucherMsg.CssClass = "small mt-1 d-block text-success";
                lblVoucherMsg.Text = msg;
            }
            else
            {
                Session["DiscountAmount"] = (decimal)0;
                Session["VoucherCode"] = null;
                Session["VoucherId"] = null;
                lblVoucherMsg.CssClass = "small mt-1 d-block text-danger";
                lblVoucherMsg.Text = msg;
            }

            CalculateSummary(cart);
        }
    }
}