<%@ Page Title="Lịch Sử Đơn Hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Orders.aspx.cs" Inherits="HuynhTramFlowers.Account.Orders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .order-card {
            background-color: #FFFFFF;
            border-radius: 20px;
            padding: 24px;
            box-shadow: 0 4px 16px rgba(42, 27, 20, 0.04);
            border: 1px solid #ECE5DE;
            margin-bottom: 20px;
        }
        .progress-step {
            font-size: 11.5px;
            font-weight: 600;
            color: #A0938C;
        }
        .progress-step.active {
            color: #872F35;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5" style="background-color: #FFFBF7;">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="serif-title mb-1" style="color: #2A1B14;">Lịch Sử Đơn Hàng Của Bạn</h2>
                    <p class="text-muted mb-0" style="font-size: 13.5px;">Theo dõi tiến trình cắm hoa và hành trình giao nhận</p>
                </div>
                <a href="<%= ResolveUrl("~/Flowers.aspx") %>" class="btn btn-dark px-4 py-2" style="background-color: #872F35; border: none; border-radius: 12px; font-size: 13px;">
                    + Đặt thêm hoa tươi
                </a>
            </div>

            <asp:Repeater ID="rptOrders" runat="server">
                <ItemTemplate>
                    <div class="order-card">
                        <div class="d-flex flex-wrap justify-content-between align-items-center pb-3 border-bottom mb-3">
                            <div>
                                <span class="fw-bold" style="font-size: 16px; color: #7A3B3B;"><%# Eval("MaDonHangCode") %></span>
                                <span class="text-muted ms-2" style="font-size: 12.5px;">Đặt ngày: <%# Convert.ToDateTime(Eval("NgayTao")).ToString("dd/MM/yyyy HH:mm") %></span>
                            </div>
                            <div>
                                <span class='badge <%# Eval("BadgeClass") %>' style="font-size: 12px; padding: 6px 14px; border-radius: 20px;">
                                    <%# Eval("TenTrangThaiTiengViet") %>
                                </span>
                            </div>
                        </div>

                        <!-- Danh sách hoa trong đơn -->
                        <div class="mb-3">
                            <asp:Repeater ID="rptItems" runat="server" DataSource='<%# Eval("ChiTiet") %>'>
                                <ItemTemplate>
                                    <div class="d-flex align-items-center justify-content-between py-2">
                                        <div class="d-flex align-items-center gap-3">
                                            <img src='<%# ResolveUrl(Eval("HinhAnh").ToString()) %>' alt="Hoa" style="width: 55px; height: 55px; object-fit: cover; border-radius: 10px;" />
                                            <div>
                                                <div class="fw-bold" style="font-size: 14px; color: #2A1B14;"><%# Eval("TenBoHoa") %></div>
                                                <small class="text-muted">Số lượng: <%# Eval("SoLuong") %> x <%# string.Format("{0:#,##0} đ", Eval("DonGia")) %></small>
                                                <%# !string.IsNullOrEmpty(Eval("LoiNhanThiep").ToString()) ? "<div class='small text-muted fst-italic'>Thiệp: \"" + Eval("LoiNhanThiep") + "\"</div>" : "" %>
                                            </div>
                                        </div>
                                        <div class="fw-bold" style="color: #2A1B14; font-size: 14px;">
                                            <%# string.Format("{0:#,##0} đ", Eval("ThanhTien")) %>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>

                        <div class="d-flex flex-wrap justify-content-between align-items-center pt-3 border-top" style="font-size: 13px;">
                            <div class="text-muted">
                                📍 Người nhận: <strong><%# Eval("HoTenNguoiNhan") %></strong> (<%# Eval("SoDienThoaiNguoiNhan") %>) - <%# Eval("DiaChiGiaoHang") %>
                                <br />
                                🕒 Lịch giao: <strong><%# Convert.ToDateTime(Eval("NgayGiaoHang")).ToString("dd/MM/yyyy") %></strong> - <%# Eval("GioGiaoHang") %>
                            </div>
                            <div class="text-end mt-2 mt-md-0">
                                <span class="text-muted">Tổng thanh toán:</span>
                                <span class="serif-title fw-bold fs-5 ms-2" style="color: #872F35;">
                                    <%# string.Format("{0:#,##0} đ", Eval("TongThanhToan")) %>
                                </span>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlNoOrders" runat="server" Visible="false" CssClass="text-center py-5">
                <div style="font-size: 50px;">📦</div>
                <h4 class="serif-title mt-3" style="color: #7A3B3B;">Bạn chưa có đơn hàng nào</h4>
                <p class="text-muted">Hãy chọn ngay một bó hoa rực rỡ để trao gửi yêu thương đến người thân yêu bạn nhé!</p>
                <a href="<%= ResolveUrl("~/Flowers.aspx") %>" class="btn btn-dark px-4 py-2 mt-2" style="background-color: #872F35; border: none; border-radius: 12px;">
                    Khám phá bộ sưu tập hoa
                </a>
            </asp:Panel>
        </div>
    </section>
</asp:Content>
