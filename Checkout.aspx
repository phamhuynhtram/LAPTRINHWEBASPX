<%@ Page Title="Đặt Hàng & Thanh Toán" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Checkout.aspx.cs" Inherits="HuynhTramFlowers.Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .checkout-box {
            background-color: #FFFFFF;
            border-radius: 20px;
            padding: 28px;
            box-shadow: 0 4px 16px rgba(42, 27, 20, 0.04);
            border: 1px solid #ECE5DE;
            margin-bottom: 24px;
        }
        .checkout-title {
            font-size: 15.5px;
            font-weight: 700;
            color: #7A3B3B;
            border-bottom: 1px solid #E5D3B3;
            padding-bottom: 10px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
            letter-spacing: 0.3px;
        }
        .payment-option-card {
            border: 1px solid #DDD4CA;
            border-radius: 14px;
            padding: 16px 18px;
            cursor: pointer;
            transition: all 0.2s ease;
            display: block;
            height: 100%;
            background-color: #FFFFFF;
        }
        .payment-option-card:hover {
            border-color: #872F35;
            background-color: #FFFDFB;
        }
        .payment-option-card.selected {
            border-color: #872F35;
            background-color: #FDF9F6;
            box-shadow: 0 0 0 1px #872F35;
        }
        .asp-radio-wrap input[type="radio"] {
            width: 17px;
            height: 17px;
            accent-color: #872F35;
            cursor: pointer;
            margin: 0;
            flex-shrink: 0;
        }
        .voucher-apply-wrap {
            display: flex;
            align-items: stretch;
            gap: 8px;
        }
        .voucher-apply-input {
            background-color: #FAF6F0;
            border: 1px solid #DFD3C3;
            border-radius: 10px !important;
            font-size: 13px;
            padding: 8px 12px;
            color: #2A1B14;
            text-transform: uppercase;
            transition: border-color 0.2s ease, background-color 0.2s ease;
        }
        .voucher-apply-input:focus {
            background-color: #FFFFFF;
            border: 1.5px solid #6E4E3D !important;
            box-shadow: 0 0 0 2.5px rgba(110, 78, 61, 0.12) !important;
            outline: none !important;
        }
        .voucher-apply-btn {
            background-color: #F4ECE1;
            color: #7A3B3B;
            border: 1px solid #D8C5AE;
            border-radius: 10px !important;
            font-size: 13px;
            font-weight: 600;
            padding: 0 16px;
            white-space: nowrap;
            transition: all 0.2s ease;
        }
        .voucher-apply-btn:hover {
            background-color: #872F35;
            border-color: #872F35;
            color: #FFFFFF;
        }
        .luxury-alert {
            background-color: #FDF4F3;
            border: 1px solid #EBCAC7;
            border-radius: 12px;
            padding: 13px 18px;
            color: #6E2328;
            font-size: 13.5px;
            display: flex;
            align-items: center;
            gap: 12px;
            box-shadow: 0 4px 14px rgba(135, 47, 53, 0.05);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5" style="background-color: #FFFBF7;">
        <div class="container">
            <h2 class="serif-title mb-1" style="color: #2A1B14;">Thông Tin Giao Hoa &amp; Thanh Toán</h2>
            <p class="text-muted mb-4" style="font-size: 13.5px;">Vui lòng điền thông tin người nhận và chọn thời gian giao hoa tại Đồng Tháp</p>

            <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="luxury-alert mb-4">
                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#872F35" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="flex-shrink: 0;">
                    <circle cx="12" cy="12" r="10"/><line x1="12" x2="12" y1="8" y2="12"/><line x1="12" x2="12.01" y1="16" y2="16"/>
                </svg>
                <div class="fw-medium"><asp:Literal ID="litAlertMsg" runat="server"></asp:Literal></div>
            </asp:Panel>

            <div class="row g-4">
                <div class="col-12 col-lg-8">
                    <div class="checkout-box">
                        <div class="checkout-title">
                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M19 21v-2a4 4 0 0 0-4-4H9a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>
                            </svg>
                            <span>1. THÔNG TIN NGƯỜI NHẬN HOA</span>
                        </div>
                        <div class="row g-3">
                            <div class="col-12 col-md-6">
                                <label class="form-label fw-bold" style="font-size: 13px;">Họ và tên người nhận <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Ví dụ: Lê Thảo My"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label fw-bold" style="font-size: 13px;">Số điện thoại người nhận <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Ví dụ: 0379226372"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label fw-bold" style="font-size: 13px;">Khu vực giao hàng <span class="text-danger">*</span></label>
                                <asp:DropDownList ID="ddlArea" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlArea_SelectedIndexChanged">
                                    <asp:ListItem Text="Nội ô TP. Cao Lãnh (Giao nhanh 2h - 20.000 đ)" Value="20000" Selected="True"></asp:ListItem>
                                    <asp:ListItem Text="Ngoại ô Cao Lãnh / Huyện lân cận (35.000 đ)" Value="35000"></asp:ListItem>
                                    <asp:ListItem Text="TP. Sa Đéc / Khu vực khác tại Đồng Tháp (50.000 đ)" Value="50000"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label fw-bold" style="font-size: 13px;">Địa chỉ nhận hoa cụ thể <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="Số nhà, tên đường, Phường/Xã..."></asp:TextBox>
                            </div>
                        </div>
                    </div>

                    <div class="checkout-box">
                        <div class="checkout-title">
                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/>
                            </svg>
                            <span>2. THỜI GIAN GIAO HOA &amp; THIỆP CHÚC</span>
                        </div>
                        <div class="row g-3">
                            <div class="col-12 col-md-6">
                                <label class="form-label fw-bold" style="font-size: 13px;">Ngày giao hoa <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtDeliveryDate" runat="server" TextMode="Date" CssClass="form-control" AutoPostBack="true" OnTextChanged="txtDeliveryDate_TextChanged"></asp:TextBox>
                                <small id="nextDayNotice" class="d-none mt-1" style="color: #872F35; font-size: 12px;">
                                    - Mẫu hoa đặt trước (Nextday Available) được giao sớm nhất từ ngày mai.
                                </small>
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label fw-bold" style="font-size: 13px;">Khung giờ giao hoa <span class="text-danger">*</span></label>
                                <asp:DropDownList ID="ddlTimeSlot" runat="server" CssClass="form-select"></asp:DropDownList>
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-bold" style="font-size: 13px;">Nội dung viết thiệp (Miễn phí)</label>
                                <asp:TextBox ID="txtCardMessage" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" placeholder="Nắn nót viết tay lời chúc gửi trao người nhận..."></asp:TextBox>
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-bold" style="font-size: 13px;">Ghi chú thêm cho Florist</label>
                                <asp:TextBox ID="txtNote" runat="server" CssClass="form-control" placeholder="Ví dụ: Đổi giấy bọc kem satin, gọi trước khi giao 15 phút..."></asp:TextBox>
                            </div>
                        </div>
                    </div>

                    <div class="checkout-box">
                        <div class="checkout-title">
                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <rect width="20" height="14" x="2" y="5" rx="2"/><line x1="2" x2="22" y1="10" y2="10"/>
                            </svg>
                            <span>3. PHƯƠNG THỨC THANH TOÁN</span>
                        </div>
                        <div class="row g-3">
                            <div class="col-12 col-md-6">
                                <label class="payment-option-card" for="<%= rbCOD.ClientID %>" id="cardCOD">
                                    <div class="d-flex align-items-center gap-2">
                                        <asp:RadioButton ID="rbCOD" runat="server" GroupName="PaymentMethod" Checked="true" CssClass="asp-radio-wrap d-inline-flex align-items-center" />
                                        <span class="fw-bold" style="font-size: 14.5px; color: #2A1B14;">Tiền mặt khi nhận hoa (COD)</span>
                                    </div>
                                    <small class="text-muted d-block mt-2" style="padding-left: 25px; line-height: 1.55;">
                                        Thanh toán cho nhân viên giao hoa sau khi kiểm tra hoa nguyên vẹn.
                                    </small>
                                </label>
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="payment-option-card" for="<%= rbVietQR.ClientID %>" id="cardVietQR">
                                    <div class="d-flex align-items-center gap-2">
                                        <asp:RadioButton ID="rbVietQR" runat="server" GroupName="PaymentMethod" CssClass="asp-radio-wrap d-inline-flex align-items-center" />
                                        <span class="fw-bold" style="font-size: 14.5px; color: #2A1B14;">Chuyển khoản quét mã VietQR</span>
                                    </div>
                                    <small class="text-muted d-block mt-2" style="padding-left: 25px; line-height: 1.55;">
                                        Quét mã QR tự động điền số tài khoản, số tiền và mã đơn hàng.
                                    </small>
                                </label>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-12 col-lg-4">
                    <div class="checkout-box" style="position: sticky; top: 100px; border-color: #D1B073;">
                        <h4 class="serif-title mb-3" style="font-size: 20px; color: #7A3B3B;">Đơn Hàng Của Bạn</h4>

                        <asp:Repeater ID="rptOrderItems" runat="server">
                            <ItemTemplate>
                                <div class="d-flex align-items-center justify-content-between gap-2 py-2 border-bottom" style="font-size: 13.5px;">
                                    <div class="d-flex align-items-center gap-2" style="min-width: 0;">
                                        <img src='<%# ResolveUrl(Eval("HinhAnh").ToString()) %>' alt="Hoa" style="width: 40px; height: 40px; object-fit: cover; border-radius: 8px; flex-shrink: 0;" />
                                        <div style="min-width: 0;">
                                            <div class="fw-bold text-dark"><%# Eval("TenBoHoa") %></div>
                                            <small class="text-muted text-nowrap"><%# Eval("SoLuong") %> x <%# string.Format("{0:#,##0}&nbsp;đ", Eval("DonGia")) %></small>
                                        </div>
                                    </div>
                                    <span class="fw-bold text-nowrap flex-shrink-0 text-end"><%# string.Format("{0:#,##0}&nbsp;đ", Eval("ThanhTien")) %></span>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>

                        <div class="pt-3 pb-2 border-bottom" style="border-color: #EAE0D5 !important;">
                            <label class="form-label fw-bold mb-1" style="font-size: 13px; color: #2A1B14;">Mã ưu đãi / Voucher</label>
                            <div class="voucher-apply-wrap">
                                <asp:TextBox ID="txtCheckoutVoucher" runat="server" CssClass="form-control voucher-apply-input" placeholder="Nhập mã (TRIAN, CHAOBAN...)"></asp:TextBox>
                                <asp:Button ID="btnApplyCheckoutVoucher" runat="server" Text="Áp dụng" CssClass="btn voucher-apply-btn" OnClick="btnApplyCheckoutVoucher_Click" CausesValidation="false" />
                            </div>
                            <asp:Label ID="lblCheckoutVoucherMsg" runat="server" CssClass="small mt-1 d-block"></asp:Label>
                        </div>

                        <div class="pt-3">
                            <div class="d-flex justify-content-between mb-2" style="font-size: 13.5px;">
                                <span class="text-muted">Tiền hàng:</span>
                                <span class="fw-bold text-nowrap"><asp:Literal ID="litSubTotal" runat="server">0 đ</asp:Literal></span>
                            </div>
                            <div class="d-flex justify-content-between mb-2" style="font-size: 13.5px;">
                                <span class="text-muted">Giảm giá voucher:</span>
                                <span class="text-success fw-bold text-nowrap">-<asp:Literal ID="litDiscount" runat="server">0 đ</asp:Literal></span>
                            </div>
                            <div class="d-flex justify-content-between mb-2" style="font-size: 13.5px;">
                                <span class="text-muted">Phí giao hoa:</span>
                                <span class="fw-bold text-nowrap"><asp:Literal ID="litShipFee" runat="server">20,000 đ</asp:Literal></span>
                            </div>

                            <hr style="border-color: #EAE0D5;" />

                            <div class="d-flex justify-content-between align-items-baseline mb-4">
                                <span class="fw-bold">TỔNG THANH TOÁN:</span>
                                <span class="serif-title fw-bold fs-4 text-nowrap" style="color: #872F35;">
                                    <asp:Literal ID="litFinalTotal" runat="server">0 đ</asp:Literal>
                                </span>
                            </div>

                            <asp:Button ID="btnConfirmOrder" runat="server" Text="XÁC NHẬN ĐẶT HOA" CssClass="btn btn-dark w-100 py-3 text-uppercase fw-bold" style="background-color: #872F35; border: none; border-radius: 14px; letter-spacing: 1px;" OnClick="btnConfirmOrder_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <script>
        //@ts-nocheck
        (function () {
            var rbCOD = document.getElementById('<%= rbCOD.ClientID %>');
            var rbVietQR = document.getElementById('<%= rbVietQR.ClientID %>');
            var cardCOD = document.getElementById('cardCOD');
            var cardVietQR = document.getElementById('cardVietQR');

            function syncPaymentCards() {
                if (!rbCOD || !rbVietQR) return;
                cardCOD.classList.toggle('selected', rbCOD.checked);
                cardVietQR.classList.toggle('selected', rbVietQR.checked);
            }

            function formatLocalDate(d) {
                var yyyy = d.getFullYear();
                var mm = String(d.getMonth() + 1).padStart(2, '0');
                var dd = String(d.getDate()).padStart(2, '0');
                return yyyy + '-' + mm + '-' + dd;
            }

            function initDeliveryDate() {
                var dateInput = document.getElementById('<%= txtDeliveryDate.ClientID %>');
                if (!dateInput) return;

                var hasNextDayParam = window.location.search.toLowerCase().indexOf('nextday=1') !== -1;
                var hasNextDaySession = sessionStorage.getItem('haute_nextday_order') === '1';
                var isNextDay = hasNextDayParam || hasNextDaySession;

                var now = new Date();
                var today = new Date(now.getFullYear(), now.getMonth(), now.getDate());
                var tomorrow = new Date(today);
                tomorrow.setDate(today.getDate() + 1);

                var todayStr = formatLocalDate(today);
                var tomorrowStr = formatLocalDate(tomorrow);

                if (isNextDay || now.getHours() >= 22) {
                    dateInput.min = tomorrowStr;
                    if (!dateInput.value || dateInput.value <= todayStr) {
                        dateInput.value = tomorrowStr;
                    }

                    if (isNextDay) {
                        var notice = document.getElementById('nextDayNotice');
                        if (notice) notice.classList.remove('d-none');

                var timeSlot = document.getElementById('<%= ddlTimeSlot.ClientID %>');
                if (timeSlot && timeSlot.value.indexOf('2 giờ') !== -1) {
                    timeSlot.selectedIndex = 0;
                }
            }
        } else {
            dateInput.min = todayStr;
            if (!dateInput.value) {
                dateInput.value = todayStr;
            }
        }
    }

    if (rbCOD) rbCOD.addEventListener('change', syncPaymentCards);
    if (rbVietQR) rbVietQR.addEventListener('change', syncPaymentCards);

    document.addEventListener('DOMContentLoaded', function () {
        syncPaymentCards();
        initDeliveryDate();
    });

    syncPaymentCards();
    initDeliveryDate();
})();
</script>
</asp:Content>