using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public partial class Checkout : Page
    {
        private DonHangDAL donHangDAL = new DonHangDAL();
        private MaGiamGiaDAL maGiamGiaDAL = new MaGiamGiaDAL();
        private ThongBaoDAL thongBaoDAL = new ThongBaoDAL();
        private GioHangDAL gioHangDAL = new GioHangDAL();

        private DateTime GetVietnamTime()
        {
            return DateTime.UtcNow.AddHours(7);
        }

        private bool IsNextDayOrder()
        {
            return Request.QueryString["nextday"] == "1";
        }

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

        // lấy danh sách sản phẩm thanh toán
        private List<GioHangItem> GetActiveCheckoutItems()
        {
            bool qtyAdjusted;
            return GetActiveCheckoutItems(out qtyAdjusted);
        }

        private List<GioHangItem> GetActiveCheckoutItems(out bool qtyAdjusted)
        {
            qtyAdjusted = false;
            List<GioHangItem> cart;
            if (IsBuyNowMode)
            {
                cart = Session["BuyNowCart"] as List<GioHangItem>;
            }
            else
            {
                cart = Session["Cart"] as List<GioHangItem>;
                if ((cart == null || cart.Count == 0) && Session["User"] != null)
                {
                    var user = (NguoiDung)Session["User"];
                    cart = gioHangDAL.GetCartByUserId(user.MaNguoiDung);
                    Session["Cart"] = cart;
                }
            }

            if (cart != null)
            {
                var currentUser = Session["User"] as NguoiDung;
                foreach (var item in cart)
                {
                    if (item.SoLuong < 1) item.SoLuong = 1;
                    if (item.SoLuong > GioHangDAL.MaxQuantityPerItem)
                    {
                        item.SoLuong = GioHangDAL.MaxQuantityPerItem;
                        qtyAdjusted = true;
                        if (!IsBuyNowMode && currentUser != null)
                        {
                            gioHangDAL.SetItemQuantity(currentUser.MaNguoiDung, item.MaBoHoa, item.SoLuong);
                        }
                    }
                }
            }

            return cart;
        }

        // tính phí giao hàng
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

        // tạo danh sách khung giờ giao hàng
        private void BindTimeSlots()
        {
            DateTime vnNow = GetVietnamTime();
            bool forceTomorrow = (vnNow.Hour >= 22) || IsNextDayOrder();
            DateTime minValidDate = forceTomorrow ? vnNow.Date.AddDays(1) : vnNow.Date;

            txtDeliveryDate.Attributes["min"] = minValidDate.ToString("yyyy-MM-dd");

            DateTime selectedDate;
            if (!DateTime.TryParse(txtDeliveryDate.Text, out selectedDate) || selectedDate.Date < minValidDate)
            {
                selectedDate = minValidDate;
                txtDeliveryDate.Text = selectedDate.ToString("yyyy-MM-dd");
            }

            var allSlots = new List<Tuple<int, string, string>>
            {
                Tuple.Create(11, "Sáng (08:00 - 11:00)", "Sáng: 08:00 - 11:00"),
                Tuple.Create(17, "Chiều (13:00 - 17:00)", "Chiều: 13:00 - 17:00"),
                Tuple.Create(20, "Tối (17:00 - 20:00)", "Tối: 17:00 - 20:00"),
                Tuple.Create(22, "Giao hỏa tốc 2 giờ", "Giao hỏa tốc 2 giờ (Ngay khi cắm xong)")
            };

            string currentSelected = ddlTimeSlot.SelectedValue;
            ddlTimeSlot.Items.Clear();

            bool isToday = (selectedDate.Date == vnNow.Date);

            foreach (var slot in allSlots)
            {
                if (isToday && slot.Item1 <= vnNow.Hour)
                    continue;

                if (IsNextDayOrder() && slot.Item2.Contains("2 giờ"))
                    continue;

                ddlTimeSlot.Items.Add(new ListItem(slot.Item3, slot.Item2));
            }

            if (ddlTimeSlot.Items.Count == 0)
            {
                txtDeliveryDate.Text = vnNow.Date.AddDays(1).ToString("yyyy-MM-dd");
                BindTimeSlots();
                return;
            }

            if (!string.IsNullOrEmpty(currentSelected) && ddlTimeSlot.Items.FindByValue(currentSelected) != null)
            {
                ddlTimeSlot.SelectedValue = currentSelected;
            }
        }

        // tải thông tin trang thanh toán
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
                txtPhone.Text = (!string.IsNullOrWhiteSpace(user.SoDienThoai) && !user.SoDienThoai.StartsWith("GG_"))
                    ? user.SoDienThoai
                    : string.Empty;
                txtAddress.Text = user.DiaChi;

                DateTime vnNow = GetVietnamTime();
                bool forceTomorrow = (vnNow.Hour >= 22) || IsNextDayOrder();
                DateTime defaultDate = forceTomorrow ? vnNow.Date.AddDays(1) : vnNow.Date;
                txtDeliveryDate.Text = defaultDate.ToString("yyyy-MM-dd");

                BindTimeSlots();

                var messages = new List<string>();
                foreach (var item in items)
                {
                    if (!string.IsNullOrWhiteSpace(item.LoiNhanThiep) && !messages.Contains(item.LoiNhanThiep.Trim()))
                    {
                        messages.Add(item.LoiNhanThiep.Trim());
                    }
                }
                if (messages.Count > 0)
                {
                    txtCardMessage.Text = string.Join("\n", messages);
                }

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

        // cập nhật khung giờ theo ngày giao
        protected void txtDeliveryDate_TextChanged(object sender, EventArgs e)
        {
            BindTimeSlots();
        }

        // hiển thị tóm tắt đơn hàng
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

        // áp dụng mã giảm giá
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

        // cập nhật phí giao hàng theo khu vực
        protected void ddlArea_SelectedIndexChanged(object sender, EventArgs e)
        {
            var cart = GetActiveCheckoutItems();
            if (cart != null) BindSummary(cart);
        }

        // xác nhận và lưu đơn hàng
        protected void btnConfirmOrder_Click(object sender, EventArgs e)
        {
            bool qtyAdjusted;
            var cart = GetActiveCheckoutItems(out qtyAdjusted);
            if (cart == null || cart.Count == 0)
            {
                Response.Redirect("~/Cart.aspx");
                return;
            }

            if (qtyAdjusted)
            {
                BindSummary(cart);
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Số lượng tối đa cho mỗi bó hoa là 10 bó. Hệ thống đã tự động điều chỉnh lại số lượng, vui lòng kiểm tra trước khi đặt hoa.";
                return;
            }

            string name = txtName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string address = txtAddress.Text.Trim();
            string dateStr = txtDeliveryDate.Text;

            var missingFields = new List<string>();
            if (string.IsNullOrEmpty(name)) missingFields.Add("Họ tên người nhận");
            if (string.IsNullOrEmpty(phone)) missingFields.Add("Số điện thoại");
            if (string.IsNullOrEmpty(address)) missingFields.Add("Địa chỉ nhận hoa");
            if (string.IsNullOrEmpty(dateStr)) missingFields.Add("Ngày giao hoa");

            if (missingFields.Count > 0)
            {
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Vui lòng bổ sung <strong>" + string.Join(", ", missingFields) + "</strong> để tiếp tục đặt hoa.";
                return;
            }

            DateTime vnNow = GetVietnamTime();
            bool forceTomorrow = (vnNow.Hour >= 22) || IsNextDayOrder();
            DateTime minValidDate = forceTomorrow ? vnNow.Date.AddDays(1) : vnNow.Date;
            DateTime deliveryDate = DateTime.Parse(dateStr);

            if (deliveryDate.Date < minValidDate)
            {
                BindTimeSlots();
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Đã qua thời gian nhận đơn giao trong ngày hôm nay (sau 22:00). Hệ thống đã tự động chuyển sang ngày giao tiếp theo, vui lòng chọn lại khung giờ!";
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
                NgayGiaoHang = deliveryDate,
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

                try
                {
                    var createdOrder = donHangDAL.GetById(orderId);
                    string orderCode = createdOrder != null ? createdOrder.MaDonHangCode : order.MaDonHangCode;
                    thongBaoDAL.ThemThongBaoDonHang(user.MaNguoiDung, orderId, "DatHangThanhCong", orderCode);
                    var syncType = System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx");
                    syncType.GetMethod("NotifyAdminNewOrder").Invoke(null, new object[] { orderCode });
                    syncType.GetMethod("NotifyFlowerUpdated").Invoke(null, null);
                }
                catch { }

                user.DiemTichLuy = donHangDAL.GetUserPoints(user.MaNguoiDung);
                Session["User"] = user;

                if (IsBuyNowMode)
                {
                    Session["BuyNowCart"] = null;
                }
                else
                {
                    gioHangDAL.ClearCart(user.MaNguoiDung);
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