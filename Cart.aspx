<%@ Page Title="Giỏ Hàng Hoa Tươi" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Cart.aspx.cs" Inherits="HuynhTramFlowers.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .cart-page-section {
            background-color: #FFFBF7;
            min-height: 75vh;
            padding-top: 28px;
            padding-bottom: 56px;
            display: flex;
            flex-direction: column;
        }
        .cart-page-section > .container {
            flex: 1;
            display: flex;
            flex-direction: column;
        }
        .cart-table-card {
            background-color: #FFFFFF;
            border-radius: 20px;
            padding: 24px;
            box-shadow: 0 4px 16px rgba(42, 27, 20, 0.04);
            border: 1px solid #ECE5DE;
        }
        .cart-summary-card {
            background-color: #FFFFFF;
            border-radius: 20px;
            padding: 24px;
            box-shadow: 0 4px 16px rgba(42, 27, 20, 0.04);
            border: 1px solid #D1B073;
            position: sticky;
            top: 100px;
        }
        .qty-btn {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            border: 1px solid #D1C7BD;
            background: #FFFFFF;
            font-weight: bold;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
        }
        .cart-empty-wrap {
            flex: 1;
            width: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 16px 0;
        }
        .cart-empty-box {
            background-color: #FFFFFF;
            border: 1px solid #EAE0D5;
            border-radius: 24px;
            padding: 56px 28px;
            text-align: center;
            width: 100%;
            max-width: 560px;
            margin: 0 auto;
            box-shadow: 0 8px 28px rgba(42, 27, 20, 0.04);
        }
        .cart-empty-icon {
            width: 64px;
            height: 64px;
            border-radius: 50%;
            background-color: #FAF5F0;
            border: 1px solid #E5D5C3;
            color: #872F35;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 18px;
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
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="cart-page-section">
        <div class="container">
            <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-info py-2 mb-3">
                <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
            </asp:Panel>

            <asp:Panel ID="pnlCartHasItems" runat="server">
                <div class="row g-4">
                    <div class="col-12 col-lg-8">
                        <div class="cart-table-card">
                            <asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">
                                <HeaderTemplate>
                                    <div class="d-none d-md-flex pb-3 border-bottom text-muted fw-bold" style="font-size: 13px;">
                                        <div style="flex: 2;">BÓ HOA</div>
                                        <div style="flex: 1;" class="text-center">ĐƠN GIÁ</div>
                                        <div style="flex: 1;" class="text-center">SỐ LƯỢNG</div>
                                        <div style="flex: 1;" class="text-end">THÀNH TIỀN</div>
                                        <div style="width: 40px;"></div>
                                    </div>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <div class="py-3 border-bottom d-flex flex-wrap align-items-center justify-content-between">
                                        <div class="d-flex align-items-center gap-3" style="flex: 2; min-width: 200px;">
                                            <img src='<%# ResolveUrl(Eval("HinhAnh").ToString()) %>' alt='<%# Eval("TenBoHoa") %>' style="width: 70px; height: 70px; object-fit: cover; border-radius: 12px;" />
                                            <div>
                                                <h5 class="serif-title mb-1" style="font-size: 16px; color: #2A1B14;">
                                                    <a href='<%# ResolveUrl("~/FlowerDetail.aspx?id=" + Eval("MaBoHoa")) %>' class="text-decoration-none text-dark"><%# Eval("TenBoHoa") %></a>
                                                </h5>
                                                <%# Eval("LoiNhanThiep") != null && !string.IsNullOrEmpty(Eval("LoiNhanThiep").ToString()) ? "<div class='text-muted small fst-italic'>Thiệp: \"" + Eval("LoiNhanThiep") + "\"</div>" : "" %>
                                            </div>
                                        </div>

                                        <div class="text-center" style="flex: 1; font-weight: 500;">
                                            <%# string.Format("{0:#,##0} đ", Eval("DonGia")) %>
                                        </div>

                                        <div class="text-center my-2 my-md-0" style="flex: 1;">
                                            <div class="d-inline-flex align-items-center gap-2">
                                                <asp:LinkButton ID="btnMinus" runat="server" CommandName="Decrease" CommandArgument='<%# Eval("MaBoHoa") %>' CssClass="qty-btn text-decoration-none text-dark">-</asp:LinkButton>
                                                <span class="fw-bold px-2"><%# Eval("SoLuong") %></span>
                                                <asp:LinkButton ID="btnPlus" runat="server" CommandName="Increase" CommandArgument='<%# Eval("MaBoHoa") %>' data-qty='<%# Eval("SoLuong") %>' OnClientClick="return checkCartPlusLimit(this);" CssClass="qty-btn text-decoration-none text-dark">+</asp:LinkButton>
                                            </div>
                                        </div>

                                        <div class="text-end fw-bold" style="flex: 1; color: #872F35;">
                                            <%# string.Format("{0:#,##0} đ", Eval("ThanhTien")) %>
                                        </div>

                                        <div style="width: 40px;" class="text-end">
                                            <asp:LinkButton ID="btnRemove" runat="server" CommandName="Remove" CommandArgument='<%# Eval("MaBoHoa") %>' CssClass="text-danger text-decoration-none fs-5" title="Xóa món này">&times;</asp:LinkButton>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>

                            <div class="d-flex justify-content-between align-items-center pt-3">
                                <a href="<%= ResolveUrl("~/Flowers.aspx") %>" style="color: #872F35; font-size: 13.5px; font-weight: 600;">
                                    ← Tiếp tục chọn thêm hoa tươi
                                </a>
                                <asp:LinkButton ID="btnClearCart" runat="server" CssClass="btn btn-sm btn-outline-danger" style="border-radius: 8px;" OnClick="btnClearCart_Click">
                                    Xóa sạch giỏ hàng
                                </asp:LinkButton>
                            </div>
                        </div>
                    </div>

                    <div class="col-12 col-lg-4">
                        <div class="cart-summary-card">
                            <h4 class="serif-title mb-3" style="color: #7A3B3B; font-size: 20px;">Tóm Tắt Đơn Hoa</h4>

                            <div class="mb-3">
                                <label class="form-label fw-bold" style="font-size: 13px;">Mã ưu đãi / Voucher</label>
                                <div class="voucher-apply-wrap">
                                    <asp:TextBox ID="txtVoucherCode" runat="server" CssClass="form-control voucher-apply-input" placeholder="Nhập mã (TRIAN, CHAOBAN...)"></asp:TextBox>
                                    <asp:Button ID="btnApplyVoucher" runat="server" Text="Áp dụng" CssClass="btn voucher-apply-btn" OnClick="btnApplyVoucher_Click" />
                                </div>
                                <asp:Label ID="lblVoucherMsg" runat="server" CssClass="small mt-1 d-block"></asp:Label>
                            </div>

                            <hr />

                            <div class="d-flex justify-content-between mb-2" style="font-size: 14px;">
                                <span class="text-muted">Tổng tiền hàng:</span>
                                <span class="fw-bold"><asp:Literal ID="litSubTotal" runat="server">0 đ</asp:Literal></span>
                            </div>

                            <div class="d-flex justify-content-between mb-2" style="font-size: 14px;">
                                <span class="text-muted">Giảm giá ưu đãi:</span>
                                <span class="text-success fw-bold">-<asp:Literal ID="litDiscount" runat="server">0 đ</asp:Literal></span>
                            </div>

                            <div class="d-flex justify-content-between mb-3" style="font-size: 14px;">
                                <span class="text-muted">Phí giao hoa (tạm tính):</span>
                                <span class="text-muted">Tính tại thanh toán</span>
                            </div>

                            <hr />

                            <div class="d-flex justify-content-between align-items-baseline mb-4">
                                <span class="fw-bold" style="font-size: 16px;">TỔNG TẠM TÍNH:</span>
                                <span class="serif-title fw-bold fs-4" style="color: #872F35;">
                                    <asp:Literal ID="litTotal" runat="server">0 đ</asp:Literal>
                                </span>
                            </div>

                            <a href="<%= ResolveUrl("~/Checkout.aspx") %>" class="btn btn-dark w-100 py-3 text-uppercase fw-bold" style="background-color: #872F35; border: none; border-radius: 14px; letter-spacing: 1px;">
                                TIẾN HÀNH ĐẶT HOA →
                            </a>

                            <div class="mt-3 text-center" style="font-size: 12px; color: #8F7F77;">
                                Bảo mật thanh toán &amp; Cam kết hoa tươi 100%
                            </div>
                        </div>
                    </div>
                </div>
            </asp:Panel>

            <asp:Panel ID="pnlCartEmpty" runat="server" Visible="false" CssClass="cart-empty-wrap">
                <div class="cart-empty-box">
                    <div class="cart-empty-icon">
                        <svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" fill="currentColor" viewBox="0 0 16 16">
                            <path d="M0 1.5A.5.5 0 0 1 .5 1H2a.5.5 0 0 1 .485.379L2.89 3H14.5a.5.5 0 0 1 .491.592l-1.5 8A.5.5 0 0 1 13 12H4a.5.5 0 0 1-.491-.408L2.01 3.607 1.61 2H.5a.5.5 0 0 1-.5-.5zM3.102 4l1.313 7h8.17l1.313-7H3.102zM5 12a2 2 0 1 0 0 4 2 2 0 0 0 0-4zm7 0a2 2 0 1 0 0 4 2 2 0 0 0 0-4zm-7 1a1 1 0 1 1 0 2 1 1 0 0 1 0-2zm7 0a1 1 0 1 1 0 2 1 1 0 0 1 0-2z"/>
                        </svg>
                    </div>
                    <h4 class="serif-title mb-2" style="color: #2A1B14; font-size: 22px;">Giỏ Hàng Của Bạn Đang Trống</h4>
                    <p class="text-muted mb-4" style="font-size: 14px; line-height: 1.7;">
                        Chưa có đóa hoa nào được chọn. Hãy ghé xem bộ sưu tập hoa tươi tinh tế của chúng tôi để trao gửi yêu thương nhé!
                    </p>
                    <a href="<%= ResolveUrl("~/Flowers.aspx") %>" class="btn btn-dark px-4 py-2 text-decoration-none" style="background-color: #872F35; border: none; border-radius: 12px; font-weight: 600;">
                        Khám Phá Bộ Sưu Tập Hoa
                    </a>
                </div>
            </asp:Panel>
        </div>
    </section>

    <script>
        // @ts-nocheck
        function checkCartPlusLimit(btn) {
            if (!btn) return true;
            var currentQty = parseInt(btn.getAttribute('data-qty'), 10) || 1;
            if (currentQty >= 10) {
                if (typeof showToast === 'function') {
                    showToast('Số lượng tối đa cho mỗi bó hoa là 10 bó.', true);
                }
                return false;
            }
            return true;
        }
    </script>
</asp:Content>