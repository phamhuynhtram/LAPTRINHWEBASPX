<%@ Page Title="Quản Lý Danh Mục" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageCategories.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageCategories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Danh Mục Hoa Tươi</h4>
            <small class="text-muted">Phân loại hoa theo dịp tặng, sự kiện và kiểu cắm</small>
        </div>
        <asp:Button ID="btnAddCat" runat="server" Text="+ THÊM DANH MỤC" CssClass="btn btn-dark px-3 py-2" style="background-color: #872F35; border: none; border-radius: 10px;" OnClick="btnAddCat_Click" />
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success py-2 mb-3">
        <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
    </asp:Panel>

    <div class="admin-card">
        <asp:GridView ID="gvCategories" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None">
            <Columns>
                <asp:BoundField DataField="MaDanhMuc" HeaderText="ID" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold" />
                <asp:BoundField DataField="TenDanhMuc" HeaderText="Tên danh mục" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold" />
                <asp:BoundField DataField="Slug" HeaderText="Đường dẫn tĩnh" HeaderStyle-CssClass="text-muted" />
                <asp:BoundField DataField="SoLuongBoHoa" HeaderText="Số lượng bó hoa" HeaderStyle-CssClass="text-muted text-center" ItemStyle-CssClass="text-center fw-bold" />
                <asp:BoundField DataField="MoTa" HeaderText="Mô tả" HeaderStyle-CssClass="text-muted" />
            </Columns>
        </asp:GridView>
    </div>

    <asp:Panel ID="pnlCatForm" runat="server" Visible="false" CssClass="admin-card mt-3">
        <h5 class="fw-bold mb-3" style="color: #7A3B3B;">Thêm Mới Danh Mục</h5>
        <div class="row g-3">
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Tên danh mục *</label>
                <asp:TextBox ID="txtCatName" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Mô tả</label>
                <asp:TextBox ID="txtCatDesc" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
        </div>
        <div class="text-end mt-3">
            <asp:Button ID="btnSaveCat" runat="server" Text="Lưu Danh Mục" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none;" OnClick="btnSaveCat_Click" />
        </div>
    </asp:Panel>
</asp:Content>
