<%@ Page Title="Quản Lý Người Dùng" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageUsers.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Quản Lý Người Dùng & Phân Quyền</h4>
            <small class="text-muted">Danh sách thành viên, điểm VIP và trạng thái tài khoản</small>
        </div>
        <asp:Button ID="btnShowAddUser" runat="server" Text="+ THÊM TÀI KHOẢN" CssClass="btn btn-dark px-3 py-2" style="background-color: #872F35; border: none; border-radius: 10px;" OnClick="btnShowAddUser_Click" />
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success py-2 mb-3">
        <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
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

    <asp:Panel ID="pnlUserForm" runat="server" Visible="false" CssClass="admin-card mt-4 border-2" style="border-color: #D1B073;">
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
                <label class="form-label fw-bold" style="font-size: 13px;">Số điện thoại (Tên đăng nhập) *</label>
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

        <div class="text-end mt-4">
            <asp:Button ID="btnCancelUser" runat="server" Text="Hủy bỏ" CssClass="btn btn-outline-secondary px-3 me-2" OnClick="btnCancelUser_Click" />
            <asp:Button ID="btnSaveUser" runat="server" Text="LƯU TÀI KHOẢN" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none;" OnClick="btnSaveUser_Click" />
        </div>
    </asp:Panel>
</asp:Content>