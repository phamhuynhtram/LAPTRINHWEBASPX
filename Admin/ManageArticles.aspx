<%@ Page Title="Quản Lý Mẹo Chăm Hoa" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageArticles.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageArticles" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Cẩm Nang Chăm Sóc Hoa Tươi</h4>
            <small class="text-muted">Danh sách các bài viết hướng dẫn bí quyết giữ hoa tươi lâu</small>
        </div>
    </div>

    <div class="admin-card">
        <asp:GridView ID="gvArticles" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None">
            <Columns>
                <asp:BoundField DataField="MaBaiViet" HeaderText="ID" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold" />
                <asp:BoundField DataField="TieuDe" HeaderText="Tiêu đề bài viết" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold" />
                <asp:BoundField DataField="TenLoaiHoa" HeaderText="Chủ đề / Loài hoa" HeaderStyle-CssClass="text-muted" />
                <asp:BoundField DataField="LuotXem" HeaderText="Lượt xem" HeaderStyle-CssClass="text-muted text-center" ItemStyle-CssClass="text-center" />
                <asp:TemplateField HeaderText="Ngày đăng" HeaderStyle-CssClass="text-muted">
                    <ItemTemplate><%# Convert.ToDateTime(Eval("NgayTao")).ToString("dd/MM/yyyy") %></ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
