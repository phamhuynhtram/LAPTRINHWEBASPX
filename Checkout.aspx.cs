using System;
using System.Collections.Generic;
using System.Web.UI;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public partial class Checkout : Page
    {
        private DonHangDAL donHangDAL = new DonHangDAL();
        private MaGiamGiaDAL maGiamGiaDAL = new MaGiamGiaDAL();

        private bool IsBuyNowMode
        {
            get
            {
                if (ViewState["IsBuyNowMode"] != null)
                    return (bool)ViewState["IsBuyNowMode"];
                return Session["CheckoutMode"] != null && Session["CheckoutMode"].ToString() == "buynow";
            }
            set
            {
                ViewState["IsBuyNowMode"] = value;
            }
        }

        private List<GioHangItem> GetActiveCheckoutItems()
        {
            if (IsBuyNowMode)
                return Session["BuyNowCart"] as List<GioHangItem>;
            return Session["Cart"] as List<GioHangItem>;
        }

        private decimal CalculateShippingFee(decimal subTotal, decimal rawShipFee, decimal totalSpend, out string freeShipReason)
        {
            freeShipReason = "";
            if (rawShipFee <= 20000)
            {
                if (totalSpend >= 1000000m)
                {
                    freeShipReason = "Freeship hạng thành viên";
                    return 0;
                }
                if (subTotal >= 800000m)
                {
                    freeShipReason = "Freeship đơn từ 800k";
                    return 0;
                }
            }
            return rawShipFee;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["User"] == null)
            {
                Response.Redirect("~/Account/Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            if (!IsPostBack)
            {
                IsBuyNowMode = (Session["CheckoutMode"] != null && Session["CheckoutMode"].ToString() == "buynow");
            }

            var items = GetActiveCheckoutItems();
            if (items == null || items.Count == 0)
            {
                Response.Redirect("~/Cart.aspx");
                return;
            }

            if (!IsPostBack)
            {
                var user = (NguoiDung)Session["User"];
                txtName.Text = user.HoTen;
                txtPhone.Text = user.SoDienThoai;
                txtAddress.Text = user.DiaChi;
                txtDeliveryDate.Text = DateTime.Now.ToString("yyyy-MM-dd");

                if (!IsBuyNowMode && Session["VoucherCode"] != null)
                {
                    txtCheckoutVoucher.Text = Session["VoucherCode"].ToString();
                    lblCheckoutVoucherMsg.Text = "Đang áp dụng mã " + Session["VoucherCode"].ToString();
                    lblCheckoutVoucherMsg.CssClass = "small mt-1 d-block text-success fw-semibold";
                }
                else if (IsBuyNowMode)
                {
                    Session["DiscountAmount"] = null;
                    Session["VoucherCode"] = null;
                    Session["VoucherId"] = null;
                }

                BindSummary(items);
            }
        }

        private void BindSummary(List<GioHangItem> cart)
        {
            rptOrderItems.DataSource = cart;
            rptOrderItems.DataBind();

            decimal subTotal = 0;
            foreach (var i in cart) subTotal += i.ThanhTien;

            decimal discount = 0;
            if (Session["DiscountAmount"] != null)
            {
                discount = (decimal)Session["DiscountAmount"];
            }
            if (discount > subTotal) discount = subTotal;

            var user = (NguoiDung)Session["User"];
            decimal totalSpend = donHangDAL.GetTotalSpendByUserId(user.MaNguoiDung);
            decimal rawShipFee = Convert.ToDecimal(ddlArea.SelectedValue);
            string freeShipReason;
            decimal shipFee = CalculateShippingFee(subTotal, rawShipFee, totalSpend, out freeShipReason);

            decimal total = subTotal - discount + shipFee;
            if (total < 0) total = 0;

            litSubTotal.Text = string.Format("{0:#,##0} đ", subTotal);
            litDiscount.Text = string.Format("{0:#,##0} đ", discount);
            litShipFee.Text = shipFee == 0 ? "0 đ (" + freeShipReason + ")" : string.Format("{0:#,##0} đ", shipFee);
            litFinalTotal.Text = string.Format("{0:#,##0} đ", total);
        }

        protected void btnApplyCheckoutVoucher_Click(object sender, EventArgs e)
        {
            var cart = GetActiveCheckoutItems();
            if (cart == null || cart.Count == 0)
            {
                Response.Redirect("~/Cart.aspx");
                return;
            }

            decimal subTotal = 0;
            foreach (var i in cart) subTotal += i.ThanhTien;

            string code = txtCheckoutVoucher.Text.Trim();
            if (string.IsNullOrEmpty(code))
            {
                Session["DiscountAmount"] = (decimal)0;
                Session["VoucherCode"] = null;
                Session["VoucherId"] = null;
                lblCheckoutVoucherMsg.CssClass = "small mt-1 d-block text-danger";
                lblCheckoutVoucherMsg.Text = "Vui lòng nhập mã ưu đãi!";
                BindSummary(cart);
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
                Session["VoucherCode"] = code.ToUpper();
                Session["VoucherId"] = voucherId;
                lblCheckoutVoucherMsg.CssClass = "small mt-1 d-block text-success fw-semibold";
                lblCheckoutVoucherMsg.Text = msg;
            }
            else
            {
                Session["DiscountAmount"] = (decimal)0;
                Session["VoucherCode"] = null;
                Session["VoucherId"] = null;
                lblCheckoutVoucherMsg.CssClass = "small mt-1 d-block text-danger";
                lblCheckoutVoucherMsg.Text = msg;
            }

            BindSummary(cart);
        }

        protected void ddlArea_SelectedIndexChanged(object sender, EventArgs e)
        {
            var cart = GetActiveCheckoutItems();
            if (cart != null) BindSummary(cart);
        }

        protected void btnConfirmOrder_Click(object sender, EventArgs e)
        {
            var cart = GetActiveCheckoutItems();
            if (cart == null || cart.Count == 0)
            {
                Response.Redirect("~/Cart.aspx");
                return;
            }

            string name = txtName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string address = txtAddress.Text.Trim();
            string dateStr = txtDeliveryDate.Text;

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(phone) || string.IsNullOrEmpty(address) || string.IsNullOrEmpty(dateStr))
            {
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Vui lòng nhập đầy đủ Tên, Số điện thoại, Địa chỉ và Ngày giao hoa!";
                return;
            }

            var user = (NguoiDung)Session["User"];
            decimal subTotal = 0;
            foreach (var i in cart) subTotal += i.ThanhTien;

            decimal discount = 0;
            if (Session["DiscountAmount"] != null) discount = (decimal)Session["DiscountAmount"];
            if (discount > subTotal) discount = subTotal;

            decimal totalSpend = donHangDAL.GetTotalSpendByUserId(user.MaNguoiDung);
            decimal rawShipFee = Convert.ToDecimal(ddlArea.SelectedValue);
            string freeShipReason;
            decimal shipFee = CalculateShippingFee(subTotal, rawShipFee, totalSpend, out freeShipReason);
            bool isFreeShip = (shipFee == 0 && rawShipFee > 0);

            decimal total = subTotal - discount + shipFee;
            if (total < 0) total = 0;

            string areaLabel = ddlArea.SelectedItem.Text.Replace("(", "- ").Replace(")", "").Trim();
            if (isFreeShip)
            {
                int dashIdx = areaLabel.IndexOf('-');
                string areaName = dashIdx > 0 ? areaLabel.Substring(0, dashIdx).Trim() : areaLabel;
                areaLabel = areaName + " - " + freeShipReason;
            }

            string paymentMethod = rbVietQR.Checked ? "ChuyenKhoanQR" : "COD";

            var order = new DonHang
            {
                MaNguoiDung = user.MaNguoiDung,
                MaGiamGia = Session["VoucherId"] != null ? (int?)Convert.ToInt32(Session["VoucherId"]) : null,
                HoTenNguoiNhan = name,
                SoDienThoaiNguoiNhan = phone,
                DiaChiGiaoHang = address + " - " + areaLabel,
                NgayGiaoHang = DateTime.Parse(dateStr),
                GioGiaoHang = ddlTimeSlot.SelectedValue,
                LoiNhanThiep = txtCardMessage.Text.Trim(),
                PhuongThucThanhToan = paymentMethod,
                TrangThaiThanhToan = "ChuaThanhToan",
                PhiGiaoHang = shipFee,
                TongTienHang = subTotal,
                SoTienGiam = discount,
                TongThanhToan = total,
                GhiChu = txtNote.Text.Trim()
            };

            var items = new List<ChiTietDonHang>();
            foreach (var ci in cart)
            {
                items.Add(new ChiTietDonHang
                {
                    MaBoHoa = ci.MaBoHoa,
                    TenBoHoa = ci.TenBoHoa,
                    DonGia = ci.DonGia,
                    SoLuong = ci.SoLuong,
                    ThanhTien = ci.ThanhTien,
                    LoiNhanThiep = ci.LoiNhanThiep
                });
            }

            try
            {
                int orderId = donHangDAL.CreateOrder(order, items);

                user.DiemTichLuy = donHangDAL.GetUserPoints(user.MaNguoiDung);
                Session["User"] = user;

                if (IsBuyNowMode)
                {
                    Session["BuyNowCart"] = null;
                }
                else
                {
                    Session["Cart"] = null;
                }

                Session["CheckoutMode"] = null;
                Session["DiscountAmount"] = null;
                Session["VoucherCode"] = null;
                Session["VoucherId"] = null;

                Response.Redirect("~/OrderSuccess.aspx?code=" + order.MaDonHangCode);
            }
            catch (Exception ex)
            {
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Có lỗi xảy ra khi tạo đơn hàng: " + ex.Message;
            }
        }
    }
}