<%@ Page Title="Đặt Hàng & Thanh Toán" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Checkout.aspx.cs" Inherits="HuynhTramFlowers.Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .checkout-box {
            background-color: #FFFFFF;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 4px 16px rgba(42, 27, 20, 0.04);
            border: 1px solid #ECE5DE;
            margin-bottom: 25px;
        }
        .checkout-title {
            font-size: 16px;
            font-weight: 700;
            color: #7A3B3B;
            border-bottom: 2px solid #C9A961;
            padding-bottom: 8px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .payment-option-card {
            border: 1px solid #D1C7BD;
            border-radius: 14px;
            padding: 16px;
            cursor: pointer;
            transition: all 0.25s ease;
        }
        .payment-option-card:hover {
            border-color: #872F35;
            background-color: #FFFDFC;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5" style="background-color: #FFFBF7;">
        <div class="container">
            <h2 class="serif-title mb-1" style="color: #2A1B14;">Thông Tin Giao Hoa & Thanh Toán</h2>
            <p class="text-muted mb-4" style="font-size: 13.5px;">Vui lòng điền thông tin người nhận và chọn thời gian giao hoa tại Đồng Tháp</p>

            <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-danger py-2 mb-3">
                <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
            </asp:Panel>

            <div class="row g-4">
                <!-- Left: Receiver & Delivery Details -->
                <div class="col-12 col-lg-8">
                    <!-- Box 1: Receiver Info -->
                    <div class="checkout-box">
                        <div class="checkout-title">
                            <span>👤 1. THÔNG TIN NGƯỜI NHẬN HOA</span>
                        </div>
                        <div class="row g-3">
                            <div class="col-12 col-md-6">
                                <label class="form-label fw-bold" style="font-size: 13px;">Họ và tên người nhận <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Ví dụ: Lê Thảo My"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label fw-bold" style="font-size: 13px;">Số điện thoại người nhận <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="0901234567"></asp:TextBox>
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

                    <!-- Box 2: Schedule & Card Message -->
                    <div class="checkout-box">
                        <div class="checkout-title">
                            <span>🕒 2. THỜI GIAN GIAO HOA & THIỆP CHÚC</span>
                        </div>
                        <div class="row g-3">
                            <div class="col-12 col-md-6">
                                <label class="form-label fw-bold" style="font-size: 13px;">Ngày giao hoa <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtDeliveryDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label fw-bold" style="font-size: 13px;">Khung giờ giao hoa <span class="text-danger">*</span></label>
                                <asp:DropDownList ID="ddlTimeSlot" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="Sáng: 08:00 - 11:00 (Nắng sớm dịu mát)" Value="Sáng (08:00 - 11:00)" Selected="True"></asp:ListItem>
                                    <asp:ListItem Text="Chiều: 13:00 - 17:00 (Trà chiều tao nhã)" Value="Chiều (13:00 - 17:00)"></asp:ListItem>
                                    <asp:ListItem Text="Tối: 17:00 - 20:00 (Bữa tối lãng mạn)" Value="Tối (17:00 - 20:00)"></asp:ListItem>
                                    <asp:ListItem Text="Giao hỏa tốc 2 giờ (Ngay khi cắm xong)" Value="Giao hỏa tốc 2 giờ"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-bold" style="font-size: 13px;">Nội dung viết thiệp chúc mừng (Miễn phí)</label>
                                <asp:TextBox ID="txtCardMessage" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" placeholder="Nắn nót viết tay lời chúc gửi trao người nhận..."></asp:TextBox>
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-bold" style="font-size: 13px;">Ghi chú thêm cho Florist</label>
                                <asp:TextBox ID="txtNote" runat="server" CssClass="form-control" placeholder="Ví dụ: Đổi giấy bọc kem satin, gọi trước khi giao 15 phút..."></asp:TextBox>
                            </div>
                        </div>
                    </div>

                    <!-- Box 3: Payment Method -->
                    <div class="checkout-box">
                        <div class="checkout-title">
                            <span>💳 3. PHƯƠNG THỨC THANH TOÁN</span>
                        </div>
                        <div class="row g-3">
                            <div class="col-12 col-md-6">
                                <div class="payment-option-card">
                                    <div class="form-check">
                                        <asp:RadioButton ID="rbCOD" runat="server" GroupName="PaymentMethod" Checked="true" CssClass="form-check-input" />
                                        <label class="form-check-label fw-bold ms-2" for="<%= rbCOD.ClientID %>">
                                            💵 Tiền mặt khi nhận hoa (COD)
                                        </label>
                                    </div>
                                    <small class="text-muted d-block mt-2 ps-4">
                                        Thanh toán cho nhân viên giao hoa sau khi kiểm tra hoa nguyên vẹn.
                                    </small>
                                </div>
                            </div>
                            <div class="col-12 col-md-6">
                                <div class="payment-option-card">
                                    <div class="form-check">
                                        <asp:RadioButton ID="rbVietQR" runat="server" GroupName="PaymentMethod" CssClass="form-check-input" />
                                        <label class="form-check-label fw-bold ms-2" for="<%= rbVietQR.ClientID %>">
                                            📱 Chuyển khoản quét mã VietQR
                                        </label>
                                    </div>
                                    <small class="text-muted d-block mt-2 ps-4">
                                        Quét mã QR tự động điền số tài khoản, số tiền và mã đơn hàng.
                                    </small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Right: Order Summary Sticky -->
                <div class="col-12 col-lg-4">
                    <div class="checkout-box" style="position: sticky; top: 100px; border-color: #D1B073;">
                        <h4 class="serif-title mb-3" style="font-size: 20px; color: #7A3B3B;">Đơn Hàng Của Bạn</h4>

                        <asp:Repeater ID="rptOrderItems" runat="server">
                            <ItemTemplate>
                                <div class="d-flex align-items-center justify-content-between py-2 border-bottom" style="font-size: 13.5px;">
                                    <div class="d-flex align-items-center gap-2">
                                        <img src='<%# ResolveUrl(Eval("HinhAnh").ToString()) %>' alt="Hoa" style="width: 40px; height: 40px; object-fit: cover; border-radius: 8px;" />
                                        <div>
                                            <div class="fw-bold text-dark"><%# Eval("TenBoHoa") %></div>
                                            <small class="text-muted"><%# Eval("SoLuong") %> x <%# string.Format("{0:#,##0} đ", Eval("DonGia")) %></small>
                                        </div>
                                    </div>
                                    <span class="fw-bold"><%# string.Format("{0:#,##0} đ", Eval("ThanhTien")) %></span>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>

                        <div class="pt-3">
                            <div class="d-flex justify-content-between mb-2" style="font-size: 13.5px;">
                                <span class="text-muted">Tiền hàng:</span>
                                <span class="fw-bold"><asp:Literal ID="litSubTotal" runat="server">0 đ</asp:Literal></span>
                            </div>
                            <div class="d-flex justify-content-between mb-2" style="font-size: 13.5px;">
                                <span class="text-muted">Giảm giá voucher:</span>
                                <span class="text-success fw-bold">-<asp:Literal ID="litDiscount" runat="server">0 đ</asp:Literal></span>
                            </div>
                            <div class="d-flex justify-content-between mb-2" style="font-size: 13.5px;">
                                <span class="text-muted">Phí giao hoa:</span>
                                <span class="fw-bold"><asp:Literal ID="litShipFee" runat="server">20,000 đ</asp:Literal></span>
                            </div>

                            <hr />

                            <div class="d-flex justify-content-between align-items-baseline mb-4">
                                <span class="fw-bold">TỔNG THANH TOÁN:</span>
                                <span class="serif-title fw-bold fs-4" style="color: #872F35;">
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
</asp:Content>
