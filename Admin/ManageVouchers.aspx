<%@ Page Title="Quản Lý Mã Giảm Giá" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageVouchers.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageVouchers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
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
        .btn-haute-add {
            height: 35px;
            padding: 0 18px;
            background: linear-gradient(135deg, #872F35 0%, #6E2328 100%);
            border: 1px solid #C9A961;
            border-radius: 9px;
            color: #FFFFFF !important;
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 0.8px;
            text-transform: uppercase;
            white-space: nowrap;
            box-shadow: 0 4px 12px rgba(135, 47, 53, 0.22);
            transition: all 0.2s ease;
        }
        .btn-haute-add:hover {
            background: linear-gradient(135deg, #98363D 0%, #7A272D 100%);
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(135, 47, 53, 0.3);
        }
        .voucher-table {
            width: 100%;
            margin-bottom: 0;
            font-size: 12.5px;
        }
        .voucher-table th {
            font-size: 11.5px;
            font-weight: 600;
            padding: 10px 6px !important;
            white-space: nowrap;
        }
        .voucher-table td {
            padding: 9px 6px !important;
            line-height: 1.35;
        }
        .voucher-table tr.haute-last-visible td {
            border-bottom: none !important;
        }
        .voucher-table .col-desc {
            min-width: 170px;
            max-width: 260px;
            white-space: normal;
            word-break: break-word;
        }
        .voucher-table .act-btn {
            width: 30px !important;
            height: 30px !important;
            padding: 0 !important;
        }
        .voucher-table .act-btn svg {
            width: 13px !important;
            height: 13px !important;
        }
        .act-btn {
            background-color: transparent !important;
        }
        .act-btn.act-edit {
            color: #8A6A2F !important;
            border-color: #DFCCA4 !important;
        }
        .act-btn.act-edit:hover {
            background-color: #C9A961 !important;
            border-color: #C9A961 !important;
            color: #FFFFFF !important;
            box-shadow: 0 6px 14px rgba(201, 169, 97, 0.30);
        }
        .act-btn.act-delete {
            color: #9E2A2B !important;
            border-color: #E3BFC1 !important;
        }
        .act-btn.act-delete:hover {
            background-color: #872F35 !important;
            border-color: #872F35 !important;
            color: #FFFFFF !important;
            box-shadow: 0 6px 14px rgba(135, 47, 53, 0.28);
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
        @keyframes hauteFadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        @keyframes hautePopUp {
            from { opacity: 0; transform: translateY(14px) scale(0.96); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <asp:UpdatePanel ID="upVouchers" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
    <div class="d-flex flex-wrap flex-xl-nowrap justify-content-between align-items-center gap-2 mb-3 admin-page-header">
        <div class="d-flex flex-wrap flex-md-nowrap align-items-center gap-2">
            <div class="position-relative" style="width: 280px;">
                <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#8C7A70" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="position: absolute; left: 12px; top: 50%; transform: translateY(-50%); pointer-events: none;">
                    <circle cx="11" cy="11" r="8" /><line x1="21" y1="21" x2="16.65" y2="16.65" />
                </svg>
                <input type="text" id="txtSearchVoucher" class="form-control admin-filter-input ps-5" placeholder="Tìm mã CODE, mô tả ưu đãi..." oninput="filterVoucherTable(true)" />
            </div>

            <select id="ddlFilterVoucherExpiry" class="form-select admin-filter-select" style="width: auto; min-width: 205px;" onchange="filterVoucherTable(true)">
                <option value="">Tất cả hạn sử dụng</option>
                <option value="VALID">Còn hạn sử dụng</option>
                <option value="EXPIRED">Đã hết hạn</option>
            </select>
        </div>

        <asp:Button ID="btnShowAddVoucher" runat="server" Text="+ THÊM MÃ GIẢM GIÁ" CssClass="btn btn-haute-add flex-shrink-0" OnClick="btnShowAddVoucher_Click" />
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
        <div id="voucherTableWrapper" class="table-responsive">
            <asp:GridView ID="gvVouchers" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle voucher-table" GridLines="None" OnRowCommand="gvVouchers_RowCommand">
                <Columns>
                    <asp:BoundField DataField="Code" HeaderText="Mã CODE" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold text-danger text-nowrap" />
                    <asp:BoundField DataField="MoTa" HeaderText="Mô tả ưu đãi" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="col-desc" />
                    <asp:BoundField DataField="PhanTramGiam" HeaderText="% Giảm" HeaderStyle-CssClass="text-muted text-center" ItemStyle-CssClass="text-center fw-bold text-nowrap" />
                    <asp:TemplateField HeaderText="Giảm tối đa" HeaderStyle-CssClass="text-muted text-end" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate><%# string.Format("{0:#,##0} đ", Eval("SoTienGiamToiDa")) %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Đơn tối thiểu" HeaderStyle-CssClass="text-muted text-end" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate><%# string.Format("{0:#,##0} đ", Eval("DonHangToiThieu")) %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Lượt dùng" HeaderStyle-CssClass="text-muted text-center" ItemStyle-CssClass="text-center text-nowrap">
                        <ItemTemplate><%# Eval("DaDung") %> / <%# Eval("SoLuong") %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Hạn sử dụng" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate><%# Convert.ToDateTime(Eval("NgayKetThuc")).ToString("dd/MM/yyyy") %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate>
                            <div class="d-inline-flex gap-1 align-items-center">
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditVoucher" CommandArgument='<%# Eval("MaGiamGiaId") %>' CssClass="act-btn act-edit" ToolTip="Sửa mã giảm giá">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M17 3a2.828 2.828 0 1 1 4 4L7.5 20.5 2 22l1.5-5.5L17 3z" /></svg>
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteVoucher" CommandArgument='<%# Eval("MaGiamGiaId") %>' CssClass="act-btn act-delete" ToolTip="Xóa mã giảm giá" OnClientClick="return confirm('Bạn có chắc chắn muốn xóa mã giảm giá này?');">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6" /><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2" /><line x1="10" y1="11" x2="10" y2="17" /><line x1="14" y1="11" x2="14" y2="17" /></svg>
                                </asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>

        <div id="voucherEmptyState" class="haute-empty-state">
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
            <div class="haute-empty-title">Không tìm thấy mã giảm giá nào phù hợp</div>
            <p class="haute-empty-desc">Hiện tại chưa có mã giảm giá nào khớp với từ khóa hoặc bộ lọc đã chọn.</p>
            <div class="haute-empty-divider"></div>
        </div>

        <div id="voucherPagerBar" class="haute-pager-bar">
            <div id="voucherPagerInfo" class="haute-pager-info"></div>
            <div id="voucherPagerBtns" class="haute-pager-btns"></div>
        </div>
    </div>

    <asp:Panel ID="pnlVoucherForm" runat="server" Visible="false" CssClass="admin-card mt-4 admin-form-gradient-border">
        <asp:LinkButton ID="btnCloseVoucherTop" runat="server" CssClass="admin-form-close-btn" ToolTip="Đóng" OnClick="btnCancelVoucher_Click">&times;</asp:LinkButton>
        <h5 class="fw-bold mb-3 pe-5" style="color: #7A3B3B;">
            <asp:Literal ID="litVoucherFormTitle" runat="server">Thêm Mới Mã Giảm Giá</asp:Literal>
        </h5>
        <asp:HiddenField ID="hfVoucherId" runat="server" Value="0" />

        <div class="row g-3">
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Mã CODE (Viết liền không dấu) *</label>
                <asp:TextBox ID="txtCode" runat="server" CssClass="form-control text-uppercase" placeholder="VD: FLOWER20"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Phần trăm giảm (%) *</label>
                <asp:TextBox ID="txtPercent" runat="server" CssClass="form-control" TextMode="Number" Text="10"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Số lượng phát hành *</label>
                <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" Text="50"></asp:TextBox>
            </div>

            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Số tiền giảm tối đa (VNĐ) *</label>
                <asp:TextBox ID="txtMaxDiscount" runat="server" CssClass="form-control" TextMode="Number" Text="50000"></asp:TextBox>
            </div>
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Giá trị đơn hàng tối thiểu (VNĐ) *</label>
                <asp:TextBox ID="txtMinOrder" runat="server" CssClass="form-control" TextMode="Number" Text="300000"></asp:TextBox>
            </div>

            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Ngày bắt đầu *</label>
                <asp:TextBox ID="txtStartDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Ngày kết thúc (Hết hạn) *</label>
                <asp:TextBox ID="txtEndDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Trạng thái</label>
                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                    <asp:ListItem Text="Đang kích hoạt" Value="true"></asp:ListItem>
                    <asp:ListItem Text="Tạm khóa" Value="false"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Mô tả ưu đãi *</label>
                <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" placeholder="VD: Giảm 10% tối đa 50k cho đơn từ 300k"></asp:TextBox>
            </div>
        </div>

        <div class="text-end mt-4 admin-form-actions">
            <asp:Button ID="btnCancelVoucher" runat="server" Text="Hủy bỏ" CssClass="btn btn-outline-secondary px-3 me-2" OnClick="btnCancelVoucher_Click" />
            <asp:Button ID="btnSaveVoucher" runat="server" Text="LƯU MÃ GIẢM GIÁ" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none;" OnClick="btnSaveVoucher_Click" />
        </div>
    </asp:Panel>
        </ContentTemplate>
    </asp:UpdatePanel>

    <script>
// @ts-nocheck
        var voucherPageSize = 10;
        var voucherCurrentPage = 1;

        function closeHauteNotifyModal() {
            var modal = document.getElementById('hauteNotifyBackdrop');
            if (modal) {
                modal.style.display = 'none';
            }
        }

        function normalizeText(str) {
            return (str || '').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/g, 'd').trim();
        }

        function parseVnDate(str) {
            var parts = (str || '').trim().split('/');
            if (parts.length !== 3) return null;
            return new Date(parseInt(parts[2], 10), parseInt(parts[1], 10) - 1, parseInt(parts[0], 10), 23, 59, 59);
        }

        function goToVoucherPage(page) {
            voucherCurrentPage = page;
            filterVoucherTable(false);
        }

        function renderVoucherPagination(totalItems, totalPages) {
            var pagerBar = document.getElementById('voucherPagerBar');
            var infoEl = document.getElementById('voucherPagerInfo');
            var btnsEl = document.getElementById('voucherPagerBtns');
            var emptyEl = document.getElementById('voucherEmptyState');
            var tableWrap = document.getElementById('voucherTableWrapper');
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
            var startIdx = (voucherCurrentPage - 1) * voucherPageSize + 1;
            var endIdx = Math.min(voucherCurrentPage * voucherPageSize, totalItems);
            infoEl.textContent = 'Hiển thị ' + startIdx + '–' + endIdx + ' trên tổng ' + totalItems + ' mã giảm giá';

            btnsEl.innerHTML = '';

            var prevBtn = document.createElement('button');
            prevBtn.type = 'button';
            prevBtn.className = 'haute-page-btn';
            prevBtn.innerHTML = '&lsaquo;';
            prevBtn.disabled = voucherCurrentPage <= 1;
            prevBtn.onclick = function () { goToVoucherPage(voucherCurrentPage - 1); };
            btnsEl.appendChild(prevBtn);

            for (var p = 1; p <= totalPages; p++) {
                var pageBtn = document.createElement('button');
                pageBtn.type = 'button';
                pageBtn.className = 'haute-page-btn' + (p === voucherCurrentPage ? ' active' : '');
                pageBtn.textContent = p;
                pageBtn.onclick = (function (pageNum) {
                    return function () { goToVoucherPage(pageNum); };
                })(p);
                btnsEl.appendChild(pageBtn);
            }

            var nextBtn = document.createElement('button');
            nextBtn.type = 'button';
            nextBtn.className = 'haute-page-btn';
            nextBtn.innerHTML = '&rsaquo;';
            nextBtn.disabled = voucherCurrentPage >= totalPages;
            nextBtn.onclick = function () { goToVoucherPage(voucherCurrentPage + 1); };
            btnsEl.appendChild(nextBtn);
        }

        function filterVoucherTable(resetPage) {
    var grid = document.getElementById('<%= gvVouchers.ClientID %>');
    if (!grid) return;

    if (resetPage) {
        voucherCurrentPage = 1;
    }

    var searchInput = document.getElementById('txtSearchVoucher');
    var ddlExpiry = document.getElementById('ddlFilterVoucherExpiry');

    var keyword = normalizeText(searchInput ? searchInput.value : '');
    var expiryMode = ddlExpiry ? ddlExpiry.value : '';
    var now = new Date();

    var rows = grid.querySelectorAll('tr');
    var matchedRows = [];

    for (var i = 1; i < rows.length; i++) {
        rows[i].classList.remove('haute-last-visible');
        var cells = rows[i].cells;
        if (!cells || cells.length < 7) continue;

        var codeText = normalizeText(cells[0].innerText);
        var descText = normalizeText(cells[1].innerText);
        var endDate = parseVnDate(cells[6].innerText);

        var matchKeyword = !keyword || codeText.indexOf(keyword) !== -1 || descText.indexOf(keyword) !== -1;
        var matchExpiry = true;
        if (expiryMode === 'VALID') {
            matchExpiry = !endDate || endDate >= now;
        } else if (expiryMode === 'EXPIRED') {
            matchExpiry = !!endDate && endDate < now;
        }

        if (matchKeyword && matchExpiry) {
            matchedRows.push(rows[i]);
        } else {
            rows[i].style.display = 'none';
        }
    }

    var totalItems = matchedRows.length;
    var totalPages = Math.max(1, Math.ceil(totalItems / voucherPageSize));
    if (voucherCurrentPage > totalPages) {
        voucherCurrentPage = totalPages;
    }

    var start = (voucherCurrentPage - 1) * voucherPageSize;
    var end = Math.min(start + voucherPageSize, totalItems);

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

    renderVoucherPagination(totalItems, totalPages);
}

document.addEventListener('DOMContentLoaded', function () {
    filterVoucherTable(true);
});

if (typeof Sys !== 'undefined' && Sys.WebForms && Sys.WebForms.PageRequestManager) {
    Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
        filterVoucherTable(false);
    });
}

document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') {
        closeHauteNotifyModal();
    }
});
</script>
</asp:Content>