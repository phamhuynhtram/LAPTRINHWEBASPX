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

        protected void Page_Load(object sender, EventArgs e)
        {
            // Kiểm tra đăng nhập
            if (Session["User"] == null)
            {
                Response.Redirect("~/Account/Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            var cart = Session["Cart"] as List<GioHangItem>;
            if (cart == null || cart.Count == 0)
            {
                Response.Redirect("~/Cart.aspx");
                return;
            }

            if (!IsPostBack)
            {
                // Điền thông tin mặc định của user
                var user = (NguoiDung)Session["User"];
                txtName.Text = user.HoTen;
                txtPhone.Text = user.SoDienThoai;
                txtAddress.Text = user.DiaChi;
                txtDeliveryDate.Text = DateTime.Now.ToString("yyyy-MM-dd");

                BindSummary(cart);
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

            decimal shipFee = Convert.ToDecimal(ddlArea.SelectedValue);
            if (subTotal >= 800000 && shipFee <= 20000)
            {
                shipFee = 0; // Freeship nội ô cho đơn từ 800k
            }

            decimal total = subTotal - discount + shipFee;
            if (total < 0) total = 0;

            litSubTotal.Text = string.Format("{0:#,##0} đ", subTotal);
            litDiscount.Text = string.Format("{0:#,##0} đ", discount);
            litShipFee.Text = string.Format("{0:#,##0} đ", shipFee);
            litFinalTotal.Text = string.Format("{0:#,##0} đ", total);
        }

        protected void ddlArea_SelectedIndexChanged(object sender, EventArgs e)
        {
            var cart = Session["Cart"] as List<GioHangItem>;
            if (cart != null) BindSummary(cart);
        }

        protected void btnConfirmOrder_Click(object sender, EventArgs e)
        {
            var cart = Session["Cart"] as List<GioHangItem>;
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

            decimal shipFee = Convert.ToDecimal(ddlArea.SelectedValue);
            if (subTotal >= 800000 && shipFee <= 20000) shipFee = 0;

            decimal total = subTotal - discount + shipFee;
            if (total < 0) total = 0;

            string paymentMethod = rbVietQR.Checked ? "ChuyenKhoanQR" : "COD";

            var order = new DonHang
            {
                MaNguoiDung = user.MaNguoiDung,
                MaGiamGia = Session["VoucherId"] != null ? (int?)Convert.ToInt32(Session["VoucherId"]) : null,
                HoTenNguoiNhan = name,
                SoDienThoaiNguoiNhan = phone,
                DiaChiGiaoHang = address + " (" + ddlArea.SelectedItem.Text + ")",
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

                // Xóa giỏ hàng
                Session["Cart"] = null;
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
