<%@ Page Title="Quản Lý Loài Hoa Lẻ" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageFlowers.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageFlowers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Danh Sách 15+ Loài Hoa Lẻ & Ý Nghĩa</h4>
            <small class="text-muted">Các loài hoa dùng để phối cắm vào các bó hoa nghệ thuật</small>
        </div>
        <asp:Button ID="btnShowAddFlower" runat="server" Text="+ THÊM LOÀI HOA MỚI" CssClass="btn btn-dark px-3 py-2" style="background-color: #872F35; border: none; border-radius: 10px;" OnClick="btnShowAddFlower_Click" />
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success py-2 mb-3">
        <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
    </asp:Panel>

    <div class="admin-card">
        <div class="table-responsive">
            <asp:GridView ID="gvFlowers" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None" OnRowCommand="gvFlowers_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaLoaiHoa" HeaderText="ID" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold" />
                    <asp:BoundField DataField="TenLoaiHoa" HeaderText="Tên loài hoa" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold text-dark" />
                    <asp:BoundField DataField="TenKhoaHoc" HeaderText="Tên khoa học" HeaderStyle-CssClass="text-muted fst-italic" />
                    <asp:BoundField DataField="MauSacChinh" HeaderText="Màu sắc" HeaderStyle-CssClass="text-muted" />
                    <asp:BoundField DataField="YNghia" HeaderText="Ý nghĩa biểu tượng" HeaderStyle-CssClass="text-muted" />
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end" ItemStyle-CssClass="text-end">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditFlower" CommandArgument='<%# Eval("MaLoaiHoa") %>' CssClass="btn btn-sm btn-outline-dark me-1" style="border-radius: 6px; font-size: 11px;">
                                ✏️ Sửa
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <!-- Edit / Add Modal Panel -->
    <asp:Panel ID="pnlEditFlower" runat="server" Visible="false" CssClass="admin-card mt-4 border-2" style="border-color: #D1B073;">
        <h5 class="fw-bold mb-3" style="color: #7A3B3B;">
            <asp:Literal ID="litFlowerFormTitle" runat="server">Thêm Loài Hoa</asp:Literal>
        </h5>
        <asp:HiddenField ID="hfFlowerId" runat="server" Value="0" />

        <div class="row g-3">
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Tên loài hoa *</label>
                <asp:TextBox ID="txtFlowerName" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Tên khoa học quốc tế</label>
                <asp:TextBox ID="txtScientificName" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Tông màu sắc chính</label>
                <asp:TextBox ID="txtColor" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Đường dẫn hình ảnh</label>
                <asp:TextBox ID="txtFlowerImg" runat="server" CssClass="form-control" Text="/Content/images/rose.jpg"></asp:TextBox>
            </div>
            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Ý nghĩa văn học & biểu tượng *</label>
                <asp:TextBox ID="txtFlowerMeaning" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Hướng dẫn bảo quản riêng loài hoa này</label>
                <asp:TextBox ID="txtFlowerCare" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control"></asp:TextBox>
            </div>
        </div>

        <div class="text-end mt-4">
            <asp:Button ID="btnCancelFlower" runat="server" Text="Hủy bỏ" CssClass="btn btn-outline-secondary px-3 me-2" OnClick="btnCancelFlower_Click" />
            <asp:Button ID="btnSaveFlower" runat="server" Text="LƯU LOÀI HOA" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none;" OnClick="btnSaveFlower_Click" />
        </div>
    </asp:Panel>
</asp:Content>
