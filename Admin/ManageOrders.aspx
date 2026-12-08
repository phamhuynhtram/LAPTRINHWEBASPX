<%@ Page Title="Quản Lý Đơn Hàng" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageOrders.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageOrders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .haute-status-panel {
            background: linear-gradient(180deg, #fffefd 0%, #fdfaf7 100%);
            border: 1px solid #cac0b1;
            border-radius: 16px;
            padding: 18px 22px;
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
        }
        .haute-status-label {
            font-size: 11px;
            font-weight: 700;
            
            text-transform: uppercase;
            color: #6B442A;
            display: flex;
            align-items: center;
            gap: 6px;
            margin-right: 4px;
        }
        .haute-status-select {
            height: 38px !important;
            padding: 0 34px 0 14px !important;
            border: 1px solid #D8C5AE !important;
            border-radius: 11px !important;
            background-color: #FFFFFF !important;
            color: #2A1B14 !important;
            font-size: 13px !important;
            font-weight: 600 !important;
            box-shadow: 0 2px 6px rgba(42, 27, 20, 0.03);
            transition: all 0.2s ease;
        }
        .haute-status-select:focus {
            border-color: #C9A961 !important;
            box-shadow: 0 0 0 3px rgba(201, 169, 97, 0.18) !important;
        }
        .btn-haute-save-status {
            height: 38px;
            padding: 0 20px;
            border-radius: 11px;
            background-color: #872F35 !important;
            border: 1px solid #872F35 !important;
            color: #FFFFFF !important;
            font-size: 12px !important;
            font-weight: 600 !important;
            letter-spacing: 0.9px;
            text-transform: uppercase;
            box-shadow: 0 6px 14px rgba(135, 47, 53, 0.2);
            transition: all 0.2s ease;
        }
        .btn-haute-save-status:hover {
            background-color: #6E2328 !important;
            border-color: #6E2328 !important;
            transform: translateY(-1px);
        }
        .btn-haute-quick-next {
            height: 38px;
            padding: 0 18px;
            border-radius: 11px;
            background-color: #FFFFFF !important;
            border: 1px solid #C9A961 !important;
            color: #7A3B3B !important;
            font-size: 12.5px !important;
            font-weight: 600 !important;
            letter-spacing: 0.3px;
            transition: all 0.2s ease;
        }
        .btn-haute-quick-next:hover {
            background-color: #F6ECE0 !important;
            border-color: #872F35 !important;
            color: #872F35 !important;
            transform: translateY(-1px);
        }
        .haute-status-hint {
            font-size: 12px;
            color: #7D6B62;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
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
            position: relative;
            background: linear-gradient(#FFFFFF, #FFFFFF) padding-box,
                        linear-gradient(135deg, #EADBC8 0%, #C5A059 50%, #EADBC8 100%) border-box;
            border: 1px solid transparent !important;
            border-radius: 16px;
            box-shadow: 0 12px 32px rgba(74, 50, 34, 0.05);
            overflow: hidden;
        }
        .admin-form-close-btn {
            position: absolute;
            top: 16px;
            right: 18px;
            width: 34px;
            height: 34px;
            border-radius: 50%;
            border: 1px solid #DFD2C2;
            background-color: #FAF6F0;
            color: #6B442A !important;
            font-size: 20px;
            font-weight: 500;
            line-height: 1;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            text-decoration: none !important;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .admin-form-close-btn:hover {
            background-color: #6B442A;
            border-color: #6B442A;
            color: #FFFFFF !important;
        }
        .admin-filter-input,
        .admin-filter-select {
            height: 35px;
            padding-top: 0.25rem;
            padding-bottom: 0.25rem;
            border-color: #E5DCCF;
            border-radius: 9px;
            font-size: 13px;
            background-color: #FFFFFF;
            color: #2A1B14;
        }
        .admin-filter-input:focus,
        .admin-filter-select:focus {
            border-color: #C9A961;
            box-shadow: 0 0 0 0.2rem rgba(201, 169, 97, 0.18);
        }
        .orders-table {
            width: 100%;
            margin-bottom: 0;
            font-size: 12.5px;
        }
        .orders-table th {
            font-size: 11.5px;
            font-weight: 600;
            padding: 10px 6px !important;
            white-space: nowrap;
        }
        .orders-table td {
            padding: 9px 6px !important;
            line-height: 1.35;
        }
        .orders-table tr.haute-last-visible td {
            border-bottom: none !important;
        }
        .orders-table .col-customer,
        .orders-table .col-receiver {
            min-width: 100px;
            max-width: 155px;
            white-space: normal;
            word-break: break-word;
        }
        .orders-table .col-deliver {
            min-width: 120px;
            max-width: 185px;
            white-space: normal;
            word-break: break-word;
        }
        .orders-table .act-btn {
            width: 30px !important;
            height: 30px !important;
            padding: 0 !important;
        }
        .orders-table .act-btn svg {
            width: 13px !important;
            height: 13px !important;
        }
        .act-btn {
            background-color: transparent !important;
        }
        .act-btn.act-view {
            color: #8A6A2F !important;
            border-color: #DFCCA4 !important;
        }
        .act-btn.act-view:hover {
            background-color: #C9A961 !important;
            border-color: #C9A961 !important;
            color: #FFFFFF !important;
            box-shadow: 0 6px 14px rgba(201, 169, 97, 0.30);
        }
        .lux-status {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 96px !important;
            height: 20px !important;
            padding: 0 8px !important;
            border-radius: 4px !important;
            font-size: 9px !important;
            font-weight: 600 !important;
            letter-spacing: 0.35px !important;
            text-transform: uppercase !important;
            line-height: 1 !important;
            box-sizing: border-box !important;
        }
        .lux-status::before {
            display: none !important;
            content: none !important;
        }
        .lux-status.badge-success {
            background-color: #FAF6EE !important;
            color: #8A6824 !important;
            border: 1px solid #DFCCA4 !important;
        }
        .lux-status.badge-danger {
            background-color: #FAF1F1 !important;
            color: #872F35 !important;
            border: 1px solid #DFB8BB !important;
        }
        .lux-status.badge-warning {
            background-color: #FDF6EA !important;
            color: #9A6A12 !important;
            border: 1px solid #E5CFA0 !important;
        }
        .lux-status.badge-info,
        .lux-status.badge-primary,
        .lux-status.badge-secondary {
            background-color: #F7F3EC !important;
            color: #5E4D48 !important;
            border: 1px solid #D8CBB8 !important;
        }
        .haute-pager-bar {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            padding-top: 14px;
            margin-top: 6px;
            border-top: 1px solid #F0E8DC;
        }
        .haute-pager-info {
            font-size: 12px;
            color: #7D6B62;
        }
        .haute-pager-btns {
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }
        .haute-page-btn {
            min-width: 30px;
            height: 30px;
            padding: 0 8px;
            border-radius: 7px;
            border: 1px solid #E5DCCF;
            background-color: #FFFFFF;
            color: #5E4D48;
            font-size: 12px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .haute-page-btn:hover:not(:disabled) {
            border-color: #C9A961;
            color: #8A6824;
            background-color: #FAF6EE;
        }
        .haute-page-btn.active {
            background-color: #872F35;
            border-color: #872F35;
            color: #FFFFFF;
            box-shadow: 0 4px 10px rgba(135, 47, 53, 0.22);
        }
        .haute-page-btn:disabled {
            opacity: 0.4;
            cursor: not-allowed;
        }
        .haute-empty-state {
            display: none;
            padding: 58px 20px 44px;
            text-align: center;
        }
        .haute-empty-icon {
            color: #C9A961;
            margin-bottom: 12px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }
        .haute-empty-title {
            font-size: 15px;
            font-weight: 700;
            color: #2A1B14;
            margin-bottom: 4px;
        }
        .haute-empty-desc {
            font-size: 13px;
            color: #8C7A70;
            margin-bottom: 0;
        }
        .haute-empty-divider {
            height: 1px;
            background-color: #EDE6DC;
            margin-top: 44px;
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
            @page {
                size: A4 portrait;
                margin: 12mm;
            }
            html, body {
                background: #FFFFFF !important;
                margin: 0 !important;
                padding: 0 !important;
                height: auto !important;
                overflow: visible !important;
            }
            body * {
                visibility: hidden !important;
            }
            .admin-sidebar,
            .sidebar,
            .admin-topbar,
            .topbar,
            header,
            nav,
            .admin-page-header,
            .admin-card:not(#<%= pnlOrderDetailModal.ClientID %>),
            .order-status-controls,
            .btn,
            button,
            #hauteNotifyBackdrop {
                display: none !important;
            }
            #<%= pnlOrderDetailModal.ClientID %>,
            #<%= pnlOrderDetailModal.ClientID %> > div:first-child,
            #<%= pnlOrderDetailModal.ClientID %> > div:last-child {
                border: none !important;
                box-shadow: none !important;
                background: #FFFFFF !important;
                padding: 0 !important;
                margin: 0 !important;
                overflow: visible !important;
            }
            #<%= pnlOrderDetailModal.ClientID %> > div:first-child,
            #<%= pnlOrderDetailModal.ClientID %> > div:last-child {
                display: none !important;
            }
            #printableInvoice,
            #printableInvoice * {
                visibility: visible !important;
            }
            #printableInvoice {
                position: static !important;
                width: 100% !important;
                max-width: 100% !important;
                margin: 0 !important;
                padding: 0 !important;
                border: none !important;
                box-shadow: none !important;
            }
            #printableInvoice .table-responsive {
                overflow: visible !important;
            }
            #printableInvoice .invoice-sign-col {
                width: 33.333333% !important;
                flex: 0 0 auto !important;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <asp:UpdatePanel ID="upOrders" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
    <div class="d-flex flex-wrap flex-xl-nowrap justify-content-start align-items-center gap-2 mb-3 admin-page-header">
        <div class="d-flex flex-wrap flex-md-nowrap align-items-center gap-2">
            <div class="position-relative" style="width: 280px;">
                <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#8C7A70" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="position: absolute; left: 12px; top: 50%; transform: translateY(-50%); pointer-events: none;">
                    <circle cx="11" cy="11" r="8" /><line x1="21" y1="21" x2="16.65" y2="16.65" />
                </svg>
                <input type="text" id="txtSearchOrder" class="form-control admin-filter-input ps-5" placeholder="Tìm mã đơn, người đặt, người nhận, SĐT..." oninput="filterOrderTable(true)" />
            </div>

            <select id="ddlFilterTimeSlot" class="form-select admin-filter-select" style="width: auto; min-width: 185px;" onchange="filterOrderTable(true)">
                <option value="">Tất cả khung giờ giao</option>
                <option value="sang">Buổi sáng</option>
                <option value="chieu">Buổi chiều</option>
                <option value="toi">Buổi tối</option>
                <option value="hoa toc">Giao hỏa tốc</option>
            </select>

            <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="form-select admin-filter-select" AutoPostBack="true" OnSelectedIndexChanged="ddlStatusFilter_SelectedIndexChanged" style="width: auto; min-width: 210px;">
                <asp:ListItem Text="Tất cả trạng thái" Value="ALL" Selected="True"></asp:ListItem>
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
        <div id="orderTableWrapper" class="table-responsive">
            <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle orders-table" GridLines="None" OnRowCommand="gvOrders_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaDonHangCode" HeaderText="Mã đơn" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold text-danger text-nowrap" />
                    <asp:BoundField DataField="TenNguoiDat" HeaderText="Người đặt" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="col-customer" />
                    <asp:BoundField DataField="HoTenNguoiNhan" HeaderText="Người nhận" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="col-receiver" />
                    <asp:BoundField DataField="SoDienThoaiNguoiNhan" HeaderText="SĐT nhận" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="text-nowrap" />
                    <asp:TemplateField HeaderText="Ngày &amp; Giờ giao" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="col-deliver">
                        <ItemTemplate>
                            <%# Convert.ToDateTime(Eval("NgayGiaoHang")).ToString("dd/MM/yyyy") %> (<%# Eval("GioGiaoHang") %>)
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Tổng tiền" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold text-dark text-nowrap">
                        <ItemTemplate>
                            <%# string.Format("{0:#,##0} đ", Eval("TongThanhToan")) %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Trạng thái" HeaderStyle-CssClass="text-muted text-center" ItemStyle-CssClass="text-center text-nowrap">
                        <ItemTemplate>
                            <span class='lux-status <%# Eval("BadgeClass") %>'><%# Eval("TenTrangThaiTiengViet") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnView" runat="server" CommandName="ViewOrder" CommandArgument='<%# Eval("MaDonHang") %>' CssClass="act-btn act-view" ToolTip="Chi tiết &amp; In phiếu">
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" /><circle cx="12" cy="12" r="3" /></svg>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="text-center py-5">
                        <div class="mb-2" style="color: #C9A961;">
                            <svg xmlns="http://www.w3.org/2000/svg" width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="12" cy="12" r="2.3" />
                                <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(0 12 12)" />
                                <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(72 12 12)" />
                                <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(144 12 12)" />
                                <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(216 12 12)" />
                                <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(288 12 12)" />
                            </svg>
                        </div>
                        <div class="fw-bold" style="color: #2A1B14; font-size: 15px;">Không có đơn hàng nào phù hợp</div>
                        <small class="text-muted">Hiện tại chưa có đơn hàng nào ở trạng thái đã chọn.</small>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>

        <div id="orderEmptyState" class="haute-empty-state">
            <div class="haute-empty-icon">
                <svg xmlns="http://www.w3.org/2000/svg" width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="2.3" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(0 12 12)" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(72 12 12)" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(144 12 12)" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(216 12 12)" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(288 12 12)" />
                </svg>
            </div>
            <div class="haute-empty-title">Không tìm thấy đơn hàng nào phù hợp</div>
            <p class="haute-empty-desc">Hiện tại chưa có đơn hàng nào khớp với từ khóa hoặc bộ lọc đã chọn.</p>
            <div class="haute-empty-divider"></div>
        </div>

        <div id="orderPagerBar" class="haute-pager-bar">
            <div id="orderPagerInfo" class="haute-pager-info"></div>
            <div id="orderPagerBtns" class="haute-pager-btns"></div>
        </div>
    </div>

    <asp:Panel ID="pnlOrderDetailModal" runat="server" Visible="false" CssClass="admin-card mt-4 admin-form-gradient-border">
        
        <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3 pe-5">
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
        <div id="printableInvoice" class="p-3 p-md-4 bg-white border rounded-3 mb-4" style="border-color: #a8a5a4 !important;">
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
                <div class="col-md-6">
                    <strong>Thời gian giao hẹn:</strong> <%= CurrentSelectedOrder.NgayGiaoHang.ToString("dd/MM/yyyy") %> - <%= CurrentSelectedOrder.GioGiaoHang %>
                </div>
               <div class="col-md-6">
                    <strong>Thanh toán:</strong>
                    <%= CurrentSelectedOrder.PhuongThucThanhToan == "COD" ? "Tiền mặt khi nhận (COD)" : "Chuyển khoản VietQR" %>
                    — <span class="fw-bold" style="<%= CurrentSelectedOrder.TrangThaiThanhToan == "DaThanhToan" ? "color: #8A6824;" : "color: #872F35;" %>">
                        <%= CurrentSelectedOrder.TrangThaiThanhToan == "DaThanhToan" ? "Đã thanh toán" : "Chưa thanh toán" %>
                    </span>
                </div>
                <div class="col-12">
                    <strong>Địa chỉ giao:</strong> <%= CurrentSelectedOrder.DiaChiGiaoHang %>
                </div>
               <% if (!string.IsNullOrWhiteSpace(CurrentSelectedOrder.LoiNhanThiep)) { %>
                <div class="col-12 p-2 rounded mt-1" style="background-color: #FFFDF9; border: 1px dashed #2A1B14;">
                    <strong>Thiệp chúc viết tay:</strong> <em>"<%= CurrentSelectedOrder.LoiNhanThiep %>"</em>
                </div>
                <% } %>

                <%-- DÁN THÊM ĐOẠN NÀY VÀO ĐÂY --%>
                <% if (!string.IsNullOrWhiteSpace(CurrentSelectedOrder.GhiChu)) { %>
                <div class="col-12 p-2 rounded mt-1" style="background-color: #FAF4EC; border: 1px dashed #872F35; color: #4A3B35;">
                    <strong style="color: #872F35;">Ghi chú cho Florist:</strong> <%= CurrentSelectedOrder.GhiChu %>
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

        <div class="haute-status-panel">
            <div class="d-flex flex-wrap align-items-center gap-2 order-status-controls">
                <span class="haute-status-label">
                    <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M12 20h9"/><path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"/>
                    </svg>
                    Cập nhật trạng thái:
                </span>

                <asp:DropDownList ID="ddlUpdateStatus" runat="server" CssClass="form-select haute-status-select" style="width: 185px;" onchange="syncOrderPaymentState()">
                    <asp:ListItem Text="Chờ xác nhận" Value="CHO_XAC_NHAN"></asp:ListItem>
                    <asp:ListItem Text="Đang cắm hoa" Value="DANG_CAM_HOA"></asp:ListItem>
                    <asp:ListItem Text="Đang giao hoa" Value="DANG_GIAO"></asp:ListItem>
                    <asp:ListItem Text="Hoàn tất" Value="HOAN_TAT"></asp:ListItem>
                    <asp:ListItem Text="Đã hủy" Value="DA_HUY"></asp:ListItem>
                </asp:DropDownList>

                <asp:DropDownList ID="ddlUpdatePayment" runat="server" CssClass="form-select haute-status-select" style="width: 185px;">
                    <asp:ListItem Text="Chưa thanh toán" Value="ChuaThanhToan"></asp:ListItem>
                    <asp:ListItem Text="Đã thanh toán" Value="DaThanhToan"></asp:ListItem>
                </asp:DropDownList>

                <asp:Button ID="btnSaveStatus" runat="server" Text="Lưu trạng thái" CssClass="btn btn-haute-save-status" OnClick="btnSaveStatus_Click" />

                <asp:Button ID="btnQuickNextStep" runat="server" Visible="false" CssClass="btn btn-haute-quick-next" OnClick="btnQuickNextStep_Click" />
            </div>

            <div class="haute-status-hint">
                <svg xmlns="http://www.w3.org/2000/svg" width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="#9C7228" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="10"/><line x1="12" y1="16" x2="12" y2="12"/><line x1="12" y1="8" x2="12.01" y2="8"/>
                </svg>
                <asp:Label ID="lblStatusHint" runat="server" CssClass="fst-italic"></asp:Label>
            </div>
        </div>
    </asp:Panel>
        </ContentTemplate>
    </asp:UpdatePanel>

    <script>
// @ts-nocheck
        var orderPageSize = 10;
        var orderCurrentPage = 1;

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

        function normalizeText(str) {
            return (str || '').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/g, 'd').trim();
        }

        function goToOrderPage(page) {
            orderCurrentPage = page;
            filterOrderTable(false);
        }

        function renderOrderPagination(totalItems, totalPages) {
            var pagerBar = document.getElementById('orderPagerBar');
            var infoEl = document.getElementById('orderPagerInfo');
            var btnsEl = document.getElementById('orderPagerBtns');
            var emptyEl = document.getElementById('orderEmptyState');
            var tableWrap = document.getElementById('orderTableWrapper');
            if (!pagerBar || !infoEl || !btnsEl) return;

            if (totalItems === 0) {
                pagerBar.style.display = 'none';
                if (tableWrap) tableWrap.style.display = 'none';
                if (emptyEl) emptyEl.style.display = 'block';
                return;
            }

            if (emptyEl) emptyEl.style.display = 'none';
            if (tableWrap) tableWrap.style.display = 'block';
            pagerBar.style.display = 'flex';
            var startIdx = (orderCurrentPage - 1) * orderPageSize + 1;
            var endIdx = Math.min(orderCurrentPage * orderPageSize, totalItems);
            infoEl.textContent = 'Hiển thị ' + startIdx + '–' + endIdx + ' trên tổng ' + totalItems + ' đơn hàng';

            btnsEl.innerHTML = '';

            var prevBtn = document.createElement('button');
            prevBtn.type = 'button';
            prevBtn.className = 'haute-page-btn';
            prevBtn.innerHTML = '&lsaquo;';
            prevBtn.disabled = orderCurrentPage <= 1;
            prevBtn.onclick = function () { goToOrderPage(orderCurrentPage - 1); };
            btnsEl.appendChild(prevBtn);

            for (var p = 1; p <= totalPages; p++) {
                var pageBtn = document.createElement('button');
                pageBtn.type = 'button';
                pageBtn.className = 'haute-page-btn' + (p === orderCurrentPage ? ' active' : '');
                pageBtn.textContent = p;
                pageBtn.onclick = (function (pageNum) {
                    return function () { goToOrderPage(pageNum); };
                })(p);
                btnsEl.appendChild(pageBtn);
            }

            var nextBtn = document.createElement('button');
            nextBtn.type = 'button';
            nextBtn.className = 'haute-page-btn';
            nextBtn.innerHTML = '&rsaquo;';
            nextBtn.disabled = orderCurrentPage >= totalPages;
            nextBtn.onclick = function () { goToOrderPage(orderCurrentPage + 1); };
            btnsEl.appendChild(nextBtn);
        }

        function filterOrderTable(resetPage) {
    var grid = document.getElementById('<%= gvOrders.ClientID %>');
    if (!grid) return;

    if (resetPage) {
        orderCurrentPage = 1;
    }

    var searchInput = document.getElementById('txtSearchOrder');
    var ddlSlot = document.getElementById('ddlFilterTimeSlot');

    var keyword = normalizeText(searchInput ? searchInput.value : '');
    var selectedSlot = ddlSlot ? ddlSlot.value : '';

    var rows = grid.querySelectorAll('tr');
    var matchedRows = [];

    for (var i = 1; i < rows.length; i++) {
        rows[i].classList.remove('haute-last-visible');
        var cells = rows[i].cells;
        if (!cells || cells.length < 6) continue;

        var codeText = normalizeText(cells[0].innerText);
        var customerText = normalizeText(cells[1].innerText);
        var receiverText = normalizeText(cells[2].innerText);
        var phoneText = normalizeText(cells[3].innerText);
        var deliverText = normalizeText(cells[4].innerText);

        var matchKeyword = !keyword ||
            codeText.indexOf(keyword) !== -1 ||
            customerText.indexOf(keyword) !== -1 ||
            receiverText.indexOf(keyword) !== -1 ||
            phoneText.indexOf(keyword) !== -1;

        var matchSlot = !selectedSlot || deliverText.indexOf(selectedSlot) !== -1;

        if (matchKeyword && matchSlot) {
            matchedRows.push(rows[i]);
        } else {
            rows[i].style.display = 'none';
        }
    }

    if (rows.length <= 1) {
        var pagerBar = document.getElementById('orderPagerBar');
        var emptyEl = document.getElementById('orderEmptyState');
        if (pagerBar) pagerBar.style.display = 'none';
        if (emptyEl) emptyEl.style.display = 'none';
        return;
    }

    var totalItems = matchedRows.length;
    var totalPages = Math.max(1, Math.ceil(totalItems / orderPageSize));
    if (orderCurrentPage > totalPages) {
        orderCurrentPage = totalPages;
    }

    var start = (orderCurrentPage - 1) * orderPageSize;
    var end = Math.min(start + orderPageSize, totalItems);

    for (var j = 0; j < matchedRows.length; j++) {
        if (j >= start && j < end) {
            matchedRows[j].style.display = '';
            if (j === end - 1) {
                matchedRows[j].classList.add('haute-last-visible');
            }
        } else {
            matchedRows[j].style.display = 'none';
        }
    }

    renderOrderPagination(totalItems, totalPages);
}

document.addEventListener('DOMContentLoaded', function () {
    filterOrderTable(true);
});

if (typeof Sys !== 'undefined' && Sys.WebForms && Sys.WebForms.PageRequestManager) {
    Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
        filterOrderTable(false);
    });
}

document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') {
        closeHauteNotifyModal();
    }
});
</script>
</asp:Content>