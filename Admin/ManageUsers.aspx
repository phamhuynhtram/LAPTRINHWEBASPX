<%@ Page Title="Quản Lý Người Dùng" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageUsers.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Quản Lý Người Dùng & Phân Quyền</h4>
            <small class="text-muted">Danh sách thành viên, điểm VIP và trạng thái tài khoản</small>
        </div>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success py-2 mb-3">
        <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
    </asp:Panel>

    <div class="admin-card">
        <div class="table-responsive">
            <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None" OnRowCommand="gvUsers_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaNguoiDung" HeaderText="ID" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold" />
                    <asp:BoundField DataField="HoTen" HeaderText="Họ và tên" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold" />
                    <asp:BoundField DataField="SoDienThoai" HeaderText="Số điện thoại" HeaderStyle-CssClass="text-muted" />
                    <asp:BoundField DataField="Email" HeaderText="Email" HeaderStyle-CssClass="text-muted" />
                    <asp:BoundField DataField="TenVaiTro" HeaderText="Vai trò" HeaderStyle-CssClass="text-muted" />
                    <asp:BoundField DataField="DiemTichLuy" HeaderText="Điểm VIP" HeaderStyle-CssClass="text-muted text-center" ItemStyle-CssClass="text-center fw-bold text-warning" />
                    <asp:TemplateField HeaderText="Trạng thái" HeaderStyle-CssClass="text-muted">
                        <ItemTemplate>
                            <span class='badge <%# Eval("TrangThai").ToString() == "HoatDong" ? "bg-success" : "bg-danger" %>'>
                                <%# Eval("TrangThai").ToString() == "HoatDong" ? "Hoạt động" : "Bị khóa" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Khóa / Mở" HeaderStyle-CssClass="text-muted text-end" ItemStyle-CssClass="text-end">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnToggle" runat="server" CommandName="ToggleLock" CommandArgument='<%# Eval("MaNguoiDung") %>' CssClass="btn btn-sm btn-outline-secondary" style="border-radius: 6px; font-size: 11px;">
                                <%# Eval("TrangThai").ToString() == "HoatDong" ? "🔒 Khóa" : "🔓 Mở khóa" %>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
