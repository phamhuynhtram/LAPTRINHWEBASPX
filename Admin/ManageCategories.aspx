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
        <div class="table-responsive">
            <asp:GridView ID="gvCategories" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None" OnRowCommand="gvCategories_RowCommand">
               <Columns>
                    <asp:BoundField DataField="MaDanhMuc" HeaderText="ID" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold" />
                    <asp:BoundField DataField="TenDanhMuc" HeaderText="Tên danh mục" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold" />
                    <asp:BoundField DataField="SoLuongBoHoa" HeaderText="Số lượng bó hoa" HeaderStyle-CssClass="text-muted text-center text-nowrap" ItemStyle-CssClass="text-center fw-bold" />
                    <asp:BoundField DataField="MoTa" HeaderText="Mô tả" HeaderStyle-CssClass="text-muted" />
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end text-nowrap" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditCat" CommandArgument='<%# Eval("MaDanhMuc") %>' CssClass="btn btn-sm btn-outline-dark me-1" style="border-radius: 6px; font-size: 11px;">
                                Sửa
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteCat" CommandArgument='<%# Eval("MaDanhMuc") %>' CssClass="btn btn-sm btn-outline-danger" style="border-radius: 6px; font-size: 11px;" OnClientClick="return confirm('Bạn có chắc chắn muốn xóa danh mục này?');">
                                Xóa
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <asp:Panel ID="pnlCatForm" runat="server" Visible="false" CssClass="admin-card mt-4 border-2" style="border-color: #D1B073;">
        <h5 class="fw-bold mb-3" style="color: #7A3B3B;">
            <asp:Literal ID="litCatFormTitle" runat="server">Thêm Mới Danh Mục</asp:Literal>
        </h5>
        <asp:HiddenField ID="hfCatId" runat="server" Value="0" />

        <div class="row g-3">
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Tên danh mục *</label>
                <asp:TextBox ID="txtCatName" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Thứ tự hiển thị</label>
                <asp:TextBox ID="txtCatOrder" runat="server" CssClass="form-control" TextMode="Number" Text="1"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Trạng thái</label>
                <asp:DropDownList ID="ddlCatStatus" runat="server" CssClass="form-select">
                    <asp:ListItem Text="Hiển thị" Value="true"></asp:ListItem>
                    <asp:ListItem Text="Ẩn tạm thời" Value="false"></asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Mô tả danh mục</label>
                <asp:TextBox ID="txtCatDesc" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control"></asp:TextBox>
            </div>
        </div>

        <div class="text-end mt-4">
            <asp:Button ID="btnCancelCat" runat="server" Text="Hủy bỏ" CssClass="btn btn-outline-secondary px-3 me-2" OnClick="btnCancelCat_Click" />
            <asp:Button ID="btnSaveCat" runat="server" Text="LƯU DANH MỤC" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none;" OnClick="btnSaveCat_Click" />
        </div>
    </asp:Panel>
</asp:Content>