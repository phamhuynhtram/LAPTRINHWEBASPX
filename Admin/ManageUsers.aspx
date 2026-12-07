<%@ Page Title="Quản Lý Người Dùng" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageUsers.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageUsers" %>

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
            z-index: 2;
        }
        .admin-form-close-btn:hover {
            background: #872F35;
            border-color: #872F35;
            color: #FFFFFF;
        }
        .admin-form-gradient-border h5 {
            padding-right: 42px;
        }
        .lux-status {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 74px !important;
            min-width: 74px !important;
            max-width: 74px !important;
            height: 20px !important;
            padding: 0 !important;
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
        .lux-status.is-active {
            background-color: #FAF6EE !important;
            color: #8A6824 !important;
            border: 1px solid #DFCCA4 !important;
        }
        .lux-status.is-locked {
            background-color: #FAF1F1 !important;
            color: #872F35 !important;
            border: 1px solid #DFB8BB !important;
        }
        .haute-action-bar {
            display: flex;
            flex-wrap: nowrap;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            margin-bottom: 14px;
        }
        .haute-action-left {
            display: flex;
            flex-wrap: nowrap;
            align-items: center;
            gap: 8px;
        }
        .haute-action-right {
            display: flex;
            align-items: center;
            flex-shrink: 0;
        }
        .haute-search-wrap {
            position: relative;
            width: 260px;
            flex-shrink: 0;
        }
        .haute-search-wrap svg {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            width: 14px;
            height: 14px;
            color: #9C8B7F;
            pointer-events: none;
        }
        .haute-control {
            width: 100%;
            height: 35px !important;
            border-radius: 9px !important;
            border: 1px solid #E5DCCF !important;
            background-color: #FFFFFF;
            color: #2A1B14;
            font-size: 13px !important;
            padding: 0 12px 0 34px;
            outline: none;
            box-shadow: none !important;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }
        .haute-control:focus {
            border-color: #C9A961 !important;
            box-shadow: 0 0 0 3px rgba(201, 169, 97, 0.14) !important;
        }
        select.haute-control {
            width: auto;
            min-width: 180px;
            padding: 0 32px 0 12px;
            cursor: pointer;
        }
        .btn-haute-add {
            height: 35px;
            padding: 0 16px;
            border-radius: 9px;
            border: 1px solid #C9A961;
            background: linear-gradient(135deg, #872F35 0%, #6E2328 100%);
            color: #FFFFFF;
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 0.8px;
            text-transform: uppercase;
            white-space: nowrap;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: 0 4px 12px rgba(135, 47, 53, 0.22);
        }
        .btn-haute-add:hover {
            background: linear-gradient(135deg, #98363D 0%, #7A272D 100%);
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(135, 47, 53, 0.30);
        }
        .haute-table {
            width: 100% !important;
            margin-bottom: 0 !important;
            font-size: 12.5px;
        }
        .haute-table th {
            font-size: 11.5px !important;
            font-weight: 600 !important;
            color: #7A6A61;
            letter-spacing: 0.35px;
            padding: 10px 6px !important;
            border-bottom: 1px solid #EDE6DC !important;
            white-space: nowrap;
        }
        .haute-table td {
            font-size: 12.5px;
            color: #4A3831;
            padding: 10px 6px !important;
            vertical-align: middle;
            border-bottom: 1px solid #F2ECE4 !important;
            white-space: normal;
            word-break: break-word;
        }
        .haute-table tr.haute-last-visible td {
            border-bottom: none !important;
        }
        .haute-table td.text-nowrap,
        .haute-table th.text-nowrap {
            white-space: nowrap !important;
        }
        .haute-table tr:hover {
            background-color: #FDFAF5;
        }
        .haute-table .act-btn {
            width: 30px !important;
            height: 30px !important;
            min-width: 30px !important;
            padding: 0 !important;
            border-radius: 8px !important;
            display: inline-flex !important;
            align-items: center;
            justify-content: center;
            background-color: transparent !important;
            transition: all 0.18s ease;
        }
        .haute-table .act-btn svg {
            width: 13px !important;
            height: 13px !important;
        }
        .haute-table .act-edit {
            color: #8A6A2F !important;
            border-color: #DFCCA4 !important;
        }
        .haute-table .act-edit:hover {
            background-color: #C9A961 !important;
            border-color: #C9A961 !important;
            color: #FFFFFF !important;
            box-shadow: 0 6px 14px rgba(201, 169, 97, 0.30);
        }
        .haute-table .act-delete {
            color: #9E2A2B !important;
            border-color: #E3BFC1 !important;
        }
        .haute-table .act-delete:hover {
            background-color: #872F35 !important;
            border-color: #872F35 !important;
            color: #FFFFFF !important;
            box-shadow: 0 6px 14px rgba(135, 47, 53, 0.28);
        }
        .haute-table .act-power-active {
            background-color: transparent !important;
            color: #8A6A2F !important;
            border-color: #DFCCA4 !important;
        }
        .haute-table .act-power-active:hover {
            background-color: #C9A961 !important;
            border-color: #C9A961 !important;
            color: #FFFFFF !important;
            box-shadow: 0 6px 14px rgba(201, 169, 97, 0.30);
        }
        .haute-table .act-power-locked {
            background-color: rgba(135, 47, 53, 0.10) !important;
            border-color: rgba(135, 47, 53, 0.35) !important;
            color: #872F35 !important;
        }
        .haute-table .act-power-locked:hover {
            background-color: #872F35 !important;
            border-color: #872F35 !important;
            color: #FFFFFF !important;
            box-shadow: 0 6px 14px rgba(135, 47, 53, 0.25);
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
        .haute-pager-bar {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            padding-top: 14px;
            margin-top: 6px;
            border-top: 1px solid #F0E8DC;
        }
        .haute-pager-info {
            font-size: 12px;
            color: #7D6B62;
        }
        .haute-pager-buttons {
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
            background: #FFFFFF;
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
            background: #FAF6EE;
        }
        .haute-page-btn.active {
            background: #872F35;
            border-color: #872F35;
            color: #FFFFFF;
            box-shadow: 0 4px 10px rgba(135, 47, 53, 0.22);
        }
        .haute-page-btn:disabled {
            opacity: 0.4;
            cursor: not-allowed;
        }
        @keyframes hauteFadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        @keyframes hautePopUp {
            from { opacity: 0; transform: translateY(14px) scale(0.96); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }
        @media (max-width: 991.98px) {
            .haute-action-bar,
            .haute-action-left {
                flex-wrap: wrap;
            }
            .haute-search-wrap {
                width: 100%;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <asp:UpdatePanel ID="upUsers" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
    <div class="haute-action-bar">
        <div class="haute-action-left">
            <div class="haute-search-wrap">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8" /><line x1="21" y1="21" x2="16.65" y2="16.65" /></svg>
                <input type="text" id="hauteUsersSearch" class="haute-control" placeholder="Tìm theo tên, SĐT hoặc email..." aria-label="Tìm kiếm người dùng" />
            </div>
            <select id="hauteUsersRole" class="haute-control" aria-label="Lọc theo vai trò">
                <option value="">Tất cả vai trò</option>
            </select>
            <select id="hauteUsersStatus" class="haute-control" aria-label="Lọc theo trạng thái">
                <option value="">Tất cả trạng thái</option>
                <option value="Hoạt động">Hoạt động</option>
                <option value="Bị khóa">Bị khóa</option>
            </select>
        </div>
        <div class="haute-action-right">
            <asp:Button ID="btnShowAddUser" runat="server" Text="+ THÊM TÀI KHOẢN MỚI" CssClass="btn-haute-add" OnClick="btnShowAddUser_Click" />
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

    <div class="admin-card haute-table-card" id="hauteUsersCard">
        <div id="hauteUsersTableWrap" class="table-responsive">
            <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle haute-table" GridLines="None" OnRowCommand="gvUsers_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaNguoiDung" HeaderText="ID" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:BoundField DataField="HoTen" HeaderText="Họ và tên" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:BoundField DataField="SoDienThoai" HeaderText="Số điện thoại" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:BoundField DataField="Email" HeaderText="Email" HeaderStyle-CssClass="text-muted text-nowrap" />
                    <asp:BoundField DataField="TenVaiTro" HeaderText="Vai trò" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-semibold text-nowrap" />
                    <asp:BoundField DataField="DiemTichLuy" HeaderText="Điểm VIP" HeaderStyle-CssClass="text-muted text-center text-nowrap" ItemStyle-CssClass="text-center fw-bold text-warning text-nowrap" />
                    <asp:TemplateField HeaderText="Trạng thái" HeaderStyle-CssClass="text-muted text-center text-nowrap" ItemStyle-CssClass="text-center text-nowrap">
                        <ItemTemplate>
                            <span class='lux-status <%# Eval("TrangThai").ToString() == "HoatDong" ? "is-active" : "is-locked" %>'>
                                <%# Eval("TrangThai").ToString() == "HoatDong" ? "Hoạt động" : "Bị khóa" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end text-nowrap" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate>
                            <div class="d-inline-flex gap-1 align-items-center">
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditUser" CommandArgument='<%# Eval("MaNguoiDung") %>' CssClass="act-btn act-edit" ToolTip="Sửa thông tin">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M17 3a2.828 2.828 0 1 1 4 4L7.5 20.5 2 22l1.5-5.5L17 3z" /></svg>
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnToggle" runat="server" CommandName="ToggleLock" CommandArgument='<%# Eval("MaNguoiDung") %>' CssClass='<%# "act-btn " + (Eval("TrangThai").ToString() == "HoatDong" ? "act-power-active" : "act-power-locked") %>' ToolTip='<%# Eval("TrangThai").ToString() == "HoatDong" ? "Khóa tài khoản" : "Mở khóa tài khoản" %>'>
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M18.36 6.64a9 9 0 1 1-12.73 0" /><line x1="12" y1="2" x2="12" y2="12" /></svg>
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteUser" CommandArgument='<%# Eval("MaNguoiDung") %>' CssClass="act-btn act-delete" ToolTip="Xóa người dùng" OnClientClick="return confirm('Bạn có chắc chắn muốn xóa vĩnh viễn người dùng này?');">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6" /><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2" /><line x1="10" y1="11" x2="10" y2="17" /><line x1="14" y1="11" x2="14" y2="17" /></svg>
                                </asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>

        <div class="haute-empty-state" id="hauteUsersEmpty">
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
            <div class="haute-empty-title">Không tìm thấy người dùng nào phù hợp</div>
            <p class="haute-empty-desc">Hiện tại chưa có tài khoản nào khớp với từ khóa hoặc bộ lọc đã chọn.</p>
        </div>

        <div class="haute-pager-bar" id="hauteUsersPager" style="display: none;">
            <span class="haute-pager-info" id="hauteUsersInfo"></span>
            <div class="haute-pager-buttons">
                <button type="button" class="haute-page-btn" id="hauteUsersPrev">&lsaquo;</button>
                <span class="haute-pager-buttons" id="hauteUsersPages"></span>
                <button type="button" class="haute-page-btn" id="hauteUsersNext">&rsaquo;</button>
            </div>
        </div>
    </div>

    <asp:Panel ID="pnlUserForm" runat="server" Visible="false" CssClass="admin-card mt-4 admin-form-gradient-border">
        <button type="button" class="admin-form-close-btn" aria-label="Đóng" onclick="document.querySelector('[id$=btnCancelUser]').click(); return false;">&times;</button>
        <h5 class="fw-bold mb-3" style="color: #7A3B3B;">
            <asp:Literal ID="litUserFormTitle" runat="server">Thêm Mới Tài Khoản</asp:Literal>
        </h5>
        <asp:HiddenField ID="hfUserId" runat="server" Value="0" />

        <div class="row g-3">
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Họ và tên *</label>
                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Số điện thoại *</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
            </div>

            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Vai trò phân quyền *</label>
                <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select"></asp:DropDownList>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Điểm tích lũy VIP</label>
                <asp:TextBox ID="txtPoints" runat="server" CssClass="form-control" TextMode="Number" Text="0"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Trạng thái tài khoản</label>
                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                    <asp:ListItem Text="Hoạt động" Value="HoatDong"></asp:ListItem>
                    <asp:ListItem Text="Bị khóa" Value="BiKhoa"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">
                    <asp:Literal ID="litPassLabel" runat="server">Mật khẩu *</asp:Literal>
                </label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Nhập mật khẩu..."></asp:TextBox>
            </div>
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Địa chỉ</label>
                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
        </div>

        <div class="text-end mt-4 admin-form-actions">
            <asp:Button ID="btnCancelUser" runat="server" Text="Hủy bỏ" CssClass="btn btn-outline-secondary px-3 me-2" OnClick="btnCancelUser_Click" />
            <asp:Button ID="btnSaveUser" runat="server" Text="LƯU TÀI KHOẢN" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none;" OnClick="btnSaveUser_Click" />
        </div>
    </asp:Panel>
        </ContentTemplate>
    </asp:UpdatePanel>

    <script>
//@ts-nocheck
(function () {
    var PAGE_SIZE = 10;

    function byIdEnd(id) {
        return document.querySelector('[id$="' + id + '"]');
    }

    function normalize(text) {
        return (text || '').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/\s+/g, ' ').trim();
    }

    function initHauteTable() {
        var table = byIdEnd('gvUsers');
        if (!table) return;
        var tableWrap = byIdEnd('hauteUsersTableWrap');
        var empty = byIdEnd('hauteUsersEmpty');
        var pager = byIdEnd('hauteUsersPager');
        var info = byIdEnd('hauteUsersInfo');
        var pages = byIdEnd('hauteUsersPages');
        var prev = byIdEnd('hauteUsersPrev');
        var next = byIdEnd('hauteUsersNext');
        var search = byIdEnd('hauteUsersSearch');
        var role = byIdEnd('hauteUsersRole');
        var status = byIdEnd('hauteUsersStatus');
        if (!tableWrap || !empty || !pager || !info || !pages || !prev || !next) return;

        var allRows = Array.prototype.filter.call(table.querySelectorAll('tr'), function (tr) {
            return tr.querySelectorAll('td').length > 0;
        });
        var currentPage = 1;
        var filtered = allRows.slice();

        function fillRoleOptions() {
            if (!role || role.options.length > 1) return;
            var seen = {};
            allRows.forEach(function (row) {
                var text = row.cells[4] ? row.cells[4].textContent.trim() : '';
                var key = normalize(text);
                if (key && !seen[key]) {
                    seen[key] = true;
                    var option = document.createElement('option');
                    option.value = key;
                    option.textContent = text;
                    role.appendChild(option);
                }
            });
        }

        function apply() {
            var keyword = normalize(search ? search.value : '');
            var selectedRole = normalize(role ? role.value : '');
            var selectedStatus = normalize(status ? status.value : '');
            filtered = allRows.filter(function (row) {
                var matchKeyword = !keyword || normalize(row.textContent).indexOf(keyword) !== -1;
                var matchRole = !selectedRole || normalize(row.cells[4] ? row.cells[4].textContent : '') === selectedRole;
                var matchStatus = !selectedStatus || normalize(row.cells[6] ? row.cells[6].textContent : '') === selectedStatus;
                return matchKeyword && matchRole && matchStatus;
            });
            currentPage = 1;
            render();
        }

        function render() {
            var total = filtered.length;
            var pageCount = Math.max(1, Math.ceil(total / PAGE_SIZE));
            if (currentPage > pageCount) currentPage = pageCount;
            allRows.forEach(function (row) {
                row.style.display = 'none';
                row.classList.remove('haute-last-visible');
            });
            if (total === 0) {
                tableWrap.style.display = 'none';
                empty.style.display = 'block';
                pager.style.display = 'none';
                return;
            }
            tableWrap.style.display = 'block';
            empty.style.display = 'none';
            pager.style.display = 'flex';
            var start = (currentPage - 1) * PAGE_SIZE;
            var end = Math.min(start + PAGE_SIZE, total);
            for (var i = start; i < end; i++) {
                filtered[i].style.display = '';
                if (i === end - 1) {
                    filtered[i].classList.add('haute-last-visible');
                }
            }
            info.textContent = 'Hiển thị ' + (start + 1) + '–' + end + ' trên tổng ' + total + ' người dùng';
            prev.disabled = currentPage === 1;
            next.disabled = currentPage === pageCount;
            pages.innerHTML = '';
            for (var p = 1; p <= pageCount; p++) {
                var button = document.createElement('button');
                button.type = 'button';
                button.className = 'haute-page-btn' + (p === currentPage ? ' active' : '');
                button.textContent = String(p);
                button.setAttribute('data-page', String(p));
                pages.appendChild(button);
            }
        }

        function go(page) {
            var pageCount = Math.max(1, Math.ceil(filtered.length / PAGE_SIZE));
            currentPage = Math.min(Math.max(page, 1), pageCount);
            render();
        }

        if (search) search.addEventListener('input', apply);
        if (role) role.addEventListener('change', apply);
        if (status) status.addEventListener('change', apply);
        prev.addEventListener('click', function () { go(currentPage - 1); });
        next.addEventListener('click', function () { go(currentPage + 1); });
        pages.addEventListener('click', function (e) {
            var target = e.target;
            while (target && target !== pages) {
                if (target.getAttribute && target.getAttribute('data-page')) {
                    go(parseInt(target.getAttribute('data-page'), 10));
                    break;
                }
                target = target.parentNode;
            }
        });

        fillRoleOptions();
        render();
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initHauteTable);
    } else {
        initHauteTable();
    }
    if (window.Sys && window.Sys.WebForms && window.Sys.WebForms.PageRequestManager) {
        window.Sys.WebForms.PageRequestManager.getInstance().add_endRequest(initHauteTable);
    }
})();

function closeHauteNotifyModal() {
    var modal = document.getElementById('hauteNotifyBackdrop');
    if (modal) {
        modal.style.display = 'none';
    }
}

document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') {
        closeHauteNotifyModal();
    }
});
</script>
</asp:Content>