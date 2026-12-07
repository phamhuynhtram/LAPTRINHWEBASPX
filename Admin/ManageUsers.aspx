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
            background: linear-gradient(#FFFFFF, #FFFFFF) padding-box,
                        linear-gradient(135deg, #EADBC8 0%, #C5A059 50%, #EADBC8 100%) border-box;
            border: 1px solid transparent !important;
            border-radius: 16px;
            box-shadow: 0 12px 32px rgba(74, 50, 34, 0.05);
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
    <asp:UpdatePanel ID="upUsers" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4 admin-page-header">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Quản Lý Người Dùng &amp; Phân Quyền</h4>
            <small class="text-muted">Danh sách thành viên, điểm VIP và trạng thái tài khoản</small>
        </div>
        <asp:Button ID="btnShowAddUser" runat="server" Text="+ THÊM TÀI KHOẢN" CssClass="btn btn-dark px-3 py-2" style="background-color: #872F35; border: none; border-radius: 10px;" OnClick="btnShowAddUser_Click" />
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
            <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None" OnRowCommand="gvUsers_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaNguoiDung" HeaderText="ID" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:BoundField DataField="HoTen" HeaderText="Họ và tên" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:BoundField DataField="SoDienThoai" HeaderText="Số điện thoại" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:BoundField DataField="Email" HeaderText="Email" HeaderStyle-CssClass="text-muted text-nowrap" />
                    <asp:BoundField DataField="TenVaiTro" HeaderText="Vai trò" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-semibold text-nowrap" />
                    <asp:BoundField DataField="DiemTichLuy" HeaderText="Điểm VIP" HeaderStyle-CssClass="text-muted text-center text-nowrap" ItemStyle-CssClass="text-center fw-bold text-warning text-nowrap" />
                    <asp:TemplateField HeaderText="Trạng thái" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <span class='fw-bold <%# Eval("TrangThai").ToString() == "HoatDong" ? "text-success" : "text-danger" %>'>
                                <%# Eval("TrangThai").ToString() == "HoatDong" ? "Hoạt động" : "Bị khóa" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end text-nowrap" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate>
                            <div class="d-inline-flex gap-1 align-items-center">
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditUser" CommandArgument='<%# Eval("MaNguoiDung") %>' CssClass="btn btn-sm btn-outline-dark" style="border-radius: 6px; font-size: 11px; width: 62px;">
                                    Sửa
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnToggle" runat="server" CommandName="ToggleLock" CommandArgument='<%# Eval("MaNguoiDung") %>' CssClass="btn btn-sm btn-outline-secondary" style="border-radius: 6px; font-size: 11px; width: 84px;">
                                    <%# Eval("TrangThai").ToString() == "HoatDong" ? "Khóa" : "Mở khóa" %>
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteUser" CommandArgument='<%# Eval("MaNguoiDung") %>' CssClass="btn btn-sm btn-outline-danger" style="border-radius: 6px; font-size: 11px; width: 62px;" OnClientClick="return confirm('Bạn có chắc chắn muốn xóa vĩnh viễn người dùng này?');">
                                    Xóa
                                </asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <asp:Panel ID="pnlUserForm" runat="server" Visible="false" CssClass="admin-card mt-4 admin-form-gradient-border">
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
                <%-- Đã bỏ chữ (Tên đăng nhập) --%>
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