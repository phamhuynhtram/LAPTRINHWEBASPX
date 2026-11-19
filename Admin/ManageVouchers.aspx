<%@ Page Title="Quản Lý Mã Giảm Giá" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageVouchers.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageVouchers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Danh Sách Mã Giảm Giá</h4>
            <small class="text-muted">Quản lý các chương trình ưu đãi, voucher sinh nhật và khuyến mãi</small>
        </div>
    </div>

    <div class="admin-card">
        <asp:GridView ID="gvVouchers" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None">
            <Columns>
                <asp:BoundField DataField="Code" HeaderText="Mã CODE" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold text-danger fs-6" />
                <asp:BoundField DataField="MoTa" HeaderText="Mô tả ưu đãi" HeaderStyle-CssClass="text-muted" />
                <asp:BoundField DataField="PhanTramGiam" HeaderText="% Giảm" HeaderStyle-CssClass="text-muted text-center" ItemStyle-CssClass="text-center fw-bold" />
                <asp:TemplateField HeaderText="Giảm tối đa" HeaderStyle-CssClass="text-muted text-end" ItemStyle-CssClass="text-end">
                    <ItemTemplate><%# string.Format("{0:#,##0} đ", Eval("SoTienGiamToiDa")) %></ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Đơn tối thiểu" HeaderStyle-CssClass="text-muted text-end" ItemStyle-CssClass="text-end">
                    <ItemTemplate><%# string.Format("{0:#,##0} đ", Eval("DonHangToiThieu")) %></ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="DaDung" HeaderText="Đã dùng" HeaderStyle-CssClass="text-muted text-center" ItemStyle-CssClass="text-center" />
                <asp:TemplateField HeaderText="Hạn sử dụng" HeaderStyle-CssClass="text-muted">
                    <ItemTemplate><%# Convert.ToDateTime(Eval("NgayKetThuc")).ToString("dd/MM/yyyy") %></ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
