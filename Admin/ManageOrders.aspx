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

        .haute-modal-backdrop {
            position: fixed;
            inset: 0;
            background: rgba(34, 21, 16, 0.35);
            z-index: 9999;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            animation: hauteFadeIn 0.25s ease forwards;
        }
        .haute-modal-card {
            position: relative;
            width: 100%;
            max-width: 420px;
            background: linear-gradient(180deg, #FFFDF9 0%, #FAF5EE 100%);
            border: 1px solid #D8C092;
            border-radius: 22px;
            padding: 34px 30px 28px;
            text-align: center;
            box-shadow: 0 20px 50px rgba(34, 21, 16, 0.18);
            animation: hautePopUp 0.28s cubic-bezier(0.16, 1, 0.3, 1) forwards;
        }
        .haute-modal-close {
            position: absolute;
            top: 14px;
            right: 16px;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            border: 1px solid #E8DDD0;
            background: #FFFFFF;
            color: #6E5A52;
            font-size: 18px;
            line-height: 1;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .haute-modal-close:hover {
            background: #872F35;
            border-color: #872F35;
            color: #FFFFFF;
        }
        .haute-modal-icon {
            width: 58px;
            height: 58px;
            margin: 0 auto 14px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .haute-modal-icon.success {
            background: #F9F2E7;
            border: 1px solid #C9A961;
            color: #7A3B3B;
        }
        .haute-modal-icon.error {
            background: #FDF1F0;
            border: 1px solid #D98A8A;
            color: #9E2A2B;
        }
        .haute-modal-eyebrow {
            font-size: 10.5px;
            font-weight: 700;
            letter-spacing: 2.2px;
            text-transform: uppercase;
            color: #9C7228;
            margin-bottom: 6px;
        }
        .haute-modal-title {
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 1.45rem;
            font-weight: 700;
            color: #2A1B14;
            margin-bottom: 10px;
        }
        .haute-modal-divider {
            width: 48px;
            height: 1px;
            background: #D1B073;
            margin: 0 auto 14px;
        }
        .haute-modal-msg {
            font-size: 14px;
            color: #5E4D48;
            line-height: 1.65;
            margin-bottom: 24px;
        }
        .haute-modal-ok {
            min-width: 140px;
            padding: 10px 28px;
            border-radius: 12px;
            border: none;
            background-color: #872F35;
            color: #FFFFFF;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: 0 6px 16px rgba(135, 47, 53, 0.25);
        }
        .haute-modal-ok:hover {
            background-color: #6E2328;
            transform: translateY(-1px);
        }
        .admin-form-gradient-border {
            background: linear-gradient(#FFFFFF, #FFFFFF) padding-box,
                        linear-gradient(135deg, #EADBC8 0%, #C5A059 50%, #EADBC8 100%) border-box;
            border: 1px solid transparent !important;
            border-radius: 16px;
            box-shadow: 0 12px 32px rgba(74, 50, 34, 0.05);
            overflow: hidden;
        }
        #printableInvoice {
            width: 100%;
            box-sizing: border-box;
        }
        #printableInvoice table {
            width: 100%;
            table-layout: fixed;
        }
        @keyframes hauteFadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        @keyframes hautePopUp {
            from { opacity: 0; transform: translateY(14px) scale(0.96); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }

        @media screen and (max-width: 767.98px) {
            #printableInvoice table {
                table-layout: auto;
                min-width: 520px;
            }
        }
        @media (max-width: 575.98px) {
            .order-status-controls {
                width: 100%;
            }
            .order-status-controls .form-select,
            .order-status-controls .btn {
                width: 100% !important;
            }
        }
        @media print {
            body * { visibility: hidden; }
            #printableInvoice, #printableInvoice * { visibility: visible; }
            #printableInvoice {
                position: absolute;
                left: 0;
                top: 0;
                width: 100%;
                border: none !important;
                padding: 12px !important;
            }
            #printableInvoice .invoice-sign-col {
                width: 33.333333%;
                flex: 0 0 auto;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <asp:UpdatePanel ID="upOrders" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4 admin-page-header">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Quản Lý Đơn Hàng</h4>
            <small class="text-muted">Xem chi tiết, cập nhật trạng thái đơn và in phiếu giao hoa</small>
        </div>
        <div class="d-flex gap-2 order-filter-wrap">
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

    <asp:Panel ID="pnlNotifyModal" runat="server" Visible="false">
        <div id="hauteNotifyBackdrop" class="haute-modal-backdrop" onclick="if(event.target === this) closeHauteNotifyModal();">
            <div class="haute-modal-card">
                <button type="button" class="haute-modal-close" aria-label="Đóng" onclick="closeHauteNotifyModal()">&times;</button>

                <asp:Panel ID="pnlIconSuccess" runat="server" CssClass="haute-modal-icon success">
                    <svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="20 6 9 17 4 12" />
                    </svg>
                </asp:Panel>

                <asp:Panel ID="pnlIconError" runat="server" Visible="false" CssClass="haute-modal-icon error">
                    <svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10" /><line x1="12" y1="8" x2="12" y2="12" /><line x1="12" y1="16" x2="12.01" y2="16" />
                    </svg>
                </asp:Panel>

                <div class="haute-modal-eyebrow">HAUTE ATELIER</div>
                <div class="haute-modal-title">
                    <asp:Literal ID="litModalTitle" runat="server">Hoàn Tất Thao Tác</asp:Literal>
                </div>
                <div class="haute-modal-divider"></div>
                <div class="haute-modal-msg">
                    <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
                </div>

                <button type="button" class="haute-modal-ok" onclick="closeHauteNotifyModal()">OK</button>
            </div>
        </div>
    </asp:Panel>

    <div class="admin-card">
        <div class="table-responsive">
            <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle mb-0" GridLines="None" OnRowCommand="gvOrders_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaDonHangCode" HeaderText="Mã đơn" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-danger text-nowrap" />
                    <asp:BoundField DataField="TenNguoiDat" HeaderText="Người đặt" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:BoundField DataField="HoTenNguoiNhan" HeaderText="Người nhận" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:BoundField DataField="SoDienThoaiNguoiNhan" HeaderText="SĐT nhận" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:TemplateField HeaderText="Ngày &amp; Giờ giao" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <%# Convert.ToDateTime(Eval("NgayGiaoHang")).ToString("dd/MM/yyyy") %> (<%# Eval("GioGiaoHang") %>)
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Tổng tiền" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-dark text-nowrap">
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
                                Chi tiết &amp; In
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="text-center py-5">
                        <div class="mb-2" style="color: #C9A961;">
                            <svg xmlns="http://www.w3.org/2000/svg" width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                                <polyline points="14 2 14 8 20 8"></polyline>
                                <line x1="9" y1="15" x2="15" y2="15"></line>
                            </svg>
                        </div>
                        <div class="fw-bold" style="color: #2A1B14; font-size: 15px;">Không có đơn hàng nào phù hợp</div>
                        <small class="text-muted">Hiện tại chưa có đơn hàng nào ở trạng thái đã chọn.</small>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>

    <asp:Panel ID="pnlOrderDetailModal" runat="server" Visible="false" CssClass="admin-card mt-4 admin-form-gradient-border">
        <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
            <h5 class="fw-bold mb-0" style="color: #7A3B3B;">
                Chi Tiết Đơn Hàng #<%= CurrentSelectedOrder != null ? CurrentSelectedOrder.MaDonHangCode : "" %>
            </h5>
            <div class="d-flex flex-wrap gap-2">
                <button type="button" class="btn btn-sm btn-dark" onclick="window.print()">
                    IN PHIẾU GIAO HOA
                </button>
                <asp:Button ID="btnCloseDetail" runat="server" Text="Đóng" CssClass="btn btn-sm btn-outline-secondary" OnClick="btnCloseDetail_Click" />
            </div>
        </div>

        <% if (CurrentSelectedOrder != null) { %>
        <div id="printableInvoice" class="p-3 p-md-4 bg-white border rounded-3 mb-4" style="border-color: #2A1B14 !important;">
            <div class="d-flex flex-wrap justify-content-between align-items-start pb-3 border-bottom mb-3 gap-3">
                <div>
                    <h4 class="fw-bold mb-0" style="font-family: 'Playfair Display', serif; color: #7A3B3B;">HAUTE Flowers</h4>
                    <small class="text-muted">Tiệm Hoa Tươi Cao Cấp - TP. Cao Lãnh, Đồng Tháp | Hotline: 0379226372</small>
                </div>
                <div class="text-sm-end">
                    <h5 class="fw-bold mb-0 text-danger"><%= CurrentSelectedOrder.MaDonHangCode %></h5>
                    <small class="text-muted">Ngày đặt: <%= CurrentSelectedOrder.NgayTao.ToString("dd/MM/yyyy HH:mm") %></small>
                </div>
            </div>

            <div class="row g-2 mb-3" style="font-size: 13.5px;">
                <div class="col-md-6">
                    <strong>Người đặt:</strong> <%= CurrentSelectedOrder.TenNguoiDat %>
                </div>
                <div class="col-md-6">
                    <strong>Người nhận:</strong> <%= CurrentSelectedOrder.HoTenNguoiNhan %> (<%= CurrentSelectedOrder.SoDienThoaiNguoiNhan %>)
                </div>
                <div class="col-12">
                    <strong>Địa chỉ giao:</strong> <%= CurrentSelectedOrder.DiaChiGiaoHang %>
                </div>
                <div class="col-md-6">
                    <strong>Thời gian giao hẹn:</strong> <%= CurrentSelectedOrder.NgayGiaoHang.ToString("dd/MM/yyyy") %> - <%= CurrentSelectedOrder.GioGiaoHang %>
                </div>
                <div class="col-md-6">
                    <strong>Thanh toán:</strong>
                    <%= CurrentSelectedOrder.PhuongThucThanhToan == "COD" ? "Tiền mặt khi nhận (COD)" : "Chuyển khoản VietQR" %>
                    — <span class="fw-bold <%= CurrentSelectedOrder.TrangThaiThanhToan == "DaThanhToan" ? "text-success" : "text-warning" %>">
                        <%= CurrentSelectedOrder.TrangThaiThanhToan == "DaThanhToan" ? "Đã thanh toán" : "Chưa thanh toán" %>
                    </span>
                </div>
                <% if (!string.IsNullOrWhiteSpace(CurrentSelectedOrder.LoiNhanThiep)) { %>
                <div class="col-12 p-2 rounded mt-1" style="background-color: #FFFDF9; border: 1px dashed #2A1B14;">
                    <strong>Thiệp chúc viết tay:</strong> <em>"<%= CurrentSelectedOrder.LoiNhanThiep %>"</em>
                </div>
                <% } %>
            </div>

            <div class="table-responsive">
                <table class="table table-bordered table-sm align-middle" style="font-size: 13px;">
                    <thead class="table-light">
                        <tr>
                            <th style="width: 44%;">Bó hoa</th>
                            <th class="text-center" style="width: 14%;">Số lượng</th>
                            <th class="text-end" style="width: 20%;">Đơn giá</th>
                            <th class="text-end" style="width: 22%;">Thành tiền</th>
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
            </div>

            <div class="row text-center pt-4 mt-4 border-top g-3" style="font-size: 12.5px;">
                <div class="col-12 col-sm-4 invoice-sign-col">
                    <div class="fw-semibold">Người Nhận Hoa</div>
                    <small class="text-muted">(Ký và ghi rõ họ tên)</small>
                </div>
                <div class="col-12 col-sm-4 invoice-sign-col">
                    <div class="fw-semibold">Nhân Viên Giao Nhận</div>
                    <small class="text-muted">(Ký xác nhận)</small>
                </div>
                <div class="col-12 col-sm-4 invoice-sign-col">
                    <div class="fw-semibold">Đại Diện HAUTE Flowers</div>
                    <small class="text-muted">(Đã xác nhận)</small>
                </div>
            </div>
        </div>
        <% } %>

        <div class="p-3 bg-light rounded-3 d-flex flex-wrap align-items-center justify-content-between gap-3">
            <div class="d-flex flex-wrap align-items-center gap-2 order-status-controls">
                <span class="fw-bold text-dark me-1" style="font-size: 13.5px;">Cập nhật trạng thái:</span>

                <asp:DropDownList ID="ddlUpdateStatus" runat="server" CssClass="form-select form-select-sm" style="width: 190px;" onchange="syncOrderPaymentState()">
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

                <asp:Button ID="btnQuickNextStep" runat="server" Visible="false" CssClass="btn btn-sm btn-success" OnClick="btnQuickNextStep_Click" />
            </div>

            <asp:Label ID="lblStatusHint" runat="server" CssClass="text-muted small fst-italic"></asp:Label>
        </div>
    </asp:Panel>
        </ContentTemplate>
    </asp:UpdatePanel>

    <script>
//@ts-nocheck
function closeHauteNotifyModal() {
    var modal = document.getElementById('hauteNotifyBackdrop');
    if (modal) {
        modal.style.display = 'none';
    }
}

function syncOrderPaymentState() {
    var ddlStatus = document.getElementById('<%= ddlUpdateStatus.ClientID %>');
    var ddlPayment = document.getElementById('<%= ddlUpdatePayment.ClientID %>');
    if (!ddlStatus || !ddlPayment) return;

    if (ddlStatus.value === 'HOAN_TAT') {
        ddlPayment.value = 'DaThanhToan';
    } else if (ddlStatus.value === 'DA_HUY') {
        ddlPayment.value = 'ChuaThanhToan';
    }
}

document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') {
        closeHauteNotifyModal();
    }
});
</script>
</asp:Content>