<%@ Page Title="Quản Lý Đơn Hàng" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageOrders.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageOrders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .badge {
            background-color: transparent !important;
            border: none !important;
            padding: 0 !important;
            border-radius: 0 !important;
            font-weight: 700;
            font-size: 13px;
        }
        .badge-warning, .bg-warning     { color: #D97706 !important; }
        .badge-info, .bg-info           { color: #0891B2 !important; }
        .badge-primary, .bg-primary     { color: #2563EB !important; }
        .badge-success, .bg-success     { color: #16A34A !important; }
        .badge-danger, .bg-danger       { color: #DC2626 !important; }
        .badge-secondary, .bg-secondary { color: #6B7280 !important; }

        @media print {
            body * { visibility: hidden; }
            #printableInvoice, #printableInvoice * { visibility: visible; }
            #printableInvoice { position: absolute; left: 0; top: 0; width: 100%; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Quản Lý Đơn Hàng</h4>
            <small class="text-muted">Xem chi tiết, cập nhật trạng thái đơn và in phiếu giao hoa</small>
        </div>
        <div class="d-flex gap-2">
            <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="form-select form-select-sm" AutoPostBack="true" OnSelectedIndexChanged="ddlStatusFilter_SelectedIndexChanged" style="width: 200px; border-radius: 10px;">
                <asp:ListItem Text="-- Tất cả trạng thái --" Value="ALL" Selected="True"></asp:ListItem>
                <asp:ListItem Text="Chờ xác nhận" Value="CHO_XAC_NHAN"></asp:ListItem>
                <asp:ListItem Text="Đang cắm hoa" Value="DANG_CAM_HOA"></asp:ListItem>
                <asp:ListItem Text="Đang giao hoa" Value="DANG_GIAO"></asp:ListItem>
                <asp:ListItem Text="Hoàn tất" Value="HOAN_TAT"></asp:ListItem>
                <asp:ListItem Text="Đã hủy" Value="DA_HUY"></asp:ListItem>
            </asp:DropDownList>
        </div>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success py-2 mb-3">
        <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
    </asp:Panel>

    <div class="admin-card">
        <div class="table-responsive">
            <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None" OnRowCommand="gvOrders_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaDonHangCode" HeaderText="Mã đơn" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-danger text-nowrap" />
                    <asp:BoundField DataField="TenNguoiDat" HeaderText="Người đặt" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:BoundField DataField="HoTenNguoiNhan" HeaderText="Người nhận" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:BoundField DataField="SoDienThoaiNguoiNhan" HeaderText="SĐT nhận" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:TemplateField HeaderText="Ngày & Giờ giao" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <%# Convert.ToDateTime(Eval("NgayGiaoHang")).ToString("dd/MM/yyyy") %> (<%# Eval("GioGiaoHang") %>)
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Tổng tiền" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-success text-nowrap">
                        <ItemTemplate>
                            <%# string.Format("{0:#,##0} đ", Eval("TongThanhToan")) %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Trạng thái" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <span class='badge <%# Eval("BadgeClass") %>'><%# Eval("TenTrangThaiTiengViet") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end text-nowrap" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnView" runat="server" CommandName="ViewOrder" CommandArgument='<%# Eval("MaDonHang") %>' CssClass="btn btn-sm btn-outline-dark" style="border-radius: 6px; font-size: 11px;">
                                Chi tiết & In
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <asp:Panel ID="pnlOrderDetailModal" runat="server" Visible="false" CssClass="admin-card mt-4 border-2" style="border-color: #872F35;">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="fw-bold mb-0" style="color: #7A3B3B;">
                Chi Tiết Đơn Hàng #<%= CurrentSelectedOrder.MaDonHangCode %>
            </h5>
            <div class="d-flex gap-2">
                <button type="button" class="btn btn-sm btn-dark" onclick="window.print()">
                    🖨️ IN PHIẾU GIAO HOA
                </button>
                <asp:Button ID="btnCloseDetail" runat="server" Text="Đóng" CssClass="btn btn-sm btn-outline-secondary" OnClick="btnCloseDetail_Click" />
            </div>
        </div>

        <div id="printableInvoice" class="p-4 bg-white border rounded-3 mb-4" style="border-color: #D1B073 !important;">
            <div class="d-flex justify-content-between align-items-center pb-3 border-bottom mb-3">
                <div>
                    <h4 class="fw-bold mb-0" style="font-family: 'Playfair Display', serif; color: #7A3B3B;">HuynhTram Flowers</h4>
                    <small class="text-muted">Tiệm Hoa Tươi Cao Cấp - TP. Cao Lãnh, Đồng Tháp | Hotline: 0379226372</small>
                </div>
                <div class="text-end">
                    <h5 class="fw-bold mb-0 text-danger"><%= CurrentSelectedOrder.MaDonHangCode %></h5>
                    <small class="text-muted">Ngày đặt: <%= CurrentSelectedOrder.NgayTao.ToString("dd/MM/yyyy HH:mm") %></small>
                </div>
            </div>

            <div class="row g-3 mb-3" style="font-size: 13.5px;">
                <div class="col-6">
                    <strong>Người đặt:</strong> <%= CurrentSelectedOrder.TenNguoiDat %>
                </div>
                <div class="col-6">
                    <strong>Người nhận:</strong> <%= CurrentSelectedOrder.HoTenNguoiNhan %> (<%= CurrentSelectedOrder.SoDienThoaiNguoiNhan %>)
                </div>
                <div class="col-12">
                    <strong>Địa chỉ giao:</strong> <%= CurrentSelectedOrder.DiaChiGiaoHang %>
                </div>
                <div class="col-6">
                    <strong>Thời gian giao hẹn:</strong> <%= CurrentSelectedOrder.NgayGiaoHang.ToString("dd/MM/yyyy") %> - <%= CurrentSelectedOrder.GioGiaoHang %>
                </div>
                <div class="col-6">
                    <strong>Hình thức thanh toán:</strong> <%= CurrentSelectedOrder.PhuongThucThanhToan == "COD" ? "Tiền mặt khi nhận (COD)" : "Chuyển khoản VietQR" %> (<%= CurrentSelectedOrder.TrangThaiThanhToan %>)
                </div>
                <div class="col-12 p-2 rounded" style="background-color: #FFFDF9; border: 1px dashed #C9A961;">
                    <strong>Thiệp chúc viết tay:</strong> <em>"<%= CurrentSelectedOrder.LoiNhanThiep %>"</em>
                </div>
            </div>

            <table class="table table-bordered table-sm" style="font-size: 13px;">
                <thead class="table-light">
                    <tr>
                        <th>Bó hoa</th>
                        <th class="text-center">Số lượng</th>
                        <th class="text-end">Đơn giá</th>
                        <th class="text-end">Thành tiền</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptModalItems" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("TenBoHoa") %></td>
                                <td class="text-center"><%# Eval("SoLuong") %></td>
                                <td class="text-end"><%# string.Format("{0:#,##0} đ", Eval("DonGia")) %></td>
                                <td class="text-end fw-bold"><%# string.Format("{0:#,##0} đ", Eval("ThanhTien")) %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                    <tr>
                        <td colspan="3" class="text-end">Phí giao hoa:</td>
                        <td class="text-end"><%= string.Format("{0:#,##0} đ", CurrentSelectedOrder.PhiGiaoHang) %></td>
                    </tr>
                    <tr>
                        <td colspan="3" class="text-end text-success">Giảm giá:</td>
                        <td class="text-end text-success">-<%= string.Format("{0:#,##0} đ", CurrentSelectedOrder.SoTienGiam) %></td>
                    </tr>
                    <tr class="fw-bold fs-6">
                        <td colspan="3" class="text-end">TỔNG THANH TOÁN:</td>
                        <td class="text-end text-danger"><%= string.Format("{0:#,##0} đ", CurrentSelectedOrder.TongThanhToan) %></td>
                    </tr>
                </tbody>
            </table>

            <div class="d-flex justify-content-between text-center pt-4 mt-4 border-top" style="font-size: 12.5px;">
                <div>
                    <div>Người Nhận Hoa</div>
                    <small class="text-muted">(Ký và ghi rõ họ tên)</small>
                </div>
                <div>
                    <div>Nhân Viên Giao Nhận</div>
                    <small class="text-muted">(Ký xác nhận)</small>
                </div>
                <div>
                    <div>Đại Diện HuynhTram Flowers</div>
                    <small class="text-muted">(Đã xác nhận)</small>
                </div>
            </div>
        </div>

        <div class="p-3 bg-light rounded-3 d-flex flex-wrap align-items-center gap-3">
            <span class="fw-bold text-dark" style="font-size: 13.5px;">Cập nhật trạng thái:</span>
            <asp:DropDownList ID="ddlUpdateStatus" runat="server" CssClass="form-select form-select-sm" style="width: 200px;">
                <asp:ListItem Text="Chờ xác nhận" Value="CHO_XAC_NHAN"></asp:ListItem>
                <asp:ListItem Text="Đang cắm hoa" Value="DANG_CAM_HOA"></asp:ListItem>
                <asp:ListItem Text="Đang giao hoa" Value="DANG_GIAO"></asp:ListItem>
                <asp:ListItem Text="Hoàn tất" Value="HOAN_TAT"></asp:ListItem>
                <asp:ListItem Text="Đã hủy" Value="DA_HUY"></asp:ListItem>
            </asp:DropDownList>
            <asp:DropDownList ID="ddlUpdatePayment" runat="server" CssClass="form-select form-select-sm" style="width: 180px;">
                <asp:ListItem Text="Chưa thanh toán" Value="ChuaThanhToan"></asp:ListItem>
                <asp:ListItem Text="Đã thanh toán" Value="DaThanhToan"></asp:ListItem>
            </asp:DropDownList>
            <asp:Button ID="btnSaveStatus" runat="server" Text="LƯU TRẠNG THÁI" CssClass="btn btn-sm btn-dark" style="background-color: #872F35; border: none;" OnClick="btnSaveStatus_Click" />
        </div>
    </asp:Panel>
</asp:Content>