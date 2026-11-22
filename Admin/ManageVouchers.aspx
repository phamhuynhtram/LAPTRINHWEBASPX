<%@ Page Title="Quản Lý Mã Giảm Giá" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageVouchers.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageVouchers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Danh Sách Mã Giảm Giá</h4>
            <small class="text-muted">Quản lý các chương trình ưu đãi, voucher sinh nhật và khuyến mãi</small>
        </div>
        <asp:Button ID="btnShowAddVoucher" runat="server" Text="+ THÊM MÃ GIẢM GIÁ" CssClass="btn btn-dark px-3 py-2" style="background-color: #872F35; border: none; border-radius: 10px;" OnClick="btnShowAddVoucher_Click" />
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success py-2 mb-3">
        <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
    </asp:Panel>

    <div class="admin-card">
        <div class="table-responsive">
            <asp:GridView ID="gvVouchers" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None" OnRowCommand="gvVouchers_RowCommand">
                <Columns>
                    <asp:BoundField DataField="Code" HeaderText="Mã CODE" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-danger fs-6 text-nowrap" />
                    <asp:BoundField DataField="MoTa" HeaderText="Mô tả ưu đãi" HeaderStyle-CssClass="text-muted" />
                    <asp:BoundField DataField="PhanTramGiam" HeaderText="% Giảm" HeaderStyle-CssClass="text-muted text-center text-nowrap" ItemStyle-CssClass="text-center fw-bold text-nowrap" />
                    <asp:TemplateField HeaderText="Giảm tối đa" HeaderStyle-CssClass="text-muted text-end text-nowrap" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate><%# string.Format("{0:#,##0} đ", Eval("SoTienGiamToiDa")) %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Đơn tối thiểu" HeaderStyle-CssClass="text-muted text-end text-nowrap" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate><%# string.Format("{0:#,##0} đ", Eval("DonHangToiThieu")) %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Lượt dùng" HeaderStyle-CssClass="text-muted text-center text-nowrap" ItemStyle-CssClass="text-center text-nowrap">
                        <ItemTemplate><%# Eval("DaDung") %> / <%# Eval("SoLuong") %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Hạn sử dụng" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate><%# Convert.ToDateTime(Eval("NgayKetThuc")).ToString("dd/MM/yyyy") %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end text-nowrap" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditVoucher" CommandArgument='<%# Eval("MaGiamGiaId") %>' CssClass="btn btn-sm btn-outline-dark me-1" style="border-radius: 6px; font-size: 11px;">
                                Sửa
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteVoucher" CommandArgument='<%# Eval("MaGiamGiaId") %>' CssClass="btn btn-sm btn-outline-danger" style="border-radius: 6px; font-size: 11px;" OnClientClick="return confirm('Bạn có chắc chắn muốn xóa mã giảm giá này?');">
                                Xóa
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <asp:Panel ID="pnlVoucherForm" runat="server" Visible="false" CssClass="admin-card mt-4 border-2" style="border-color: #D1B073;">
        <h5 class="fw-bold mb-3" style="color: #7A3B3B;">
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

        <div class="text-end mt-4">
            <asp:Button ID="btnCancelVoucher" runat="server" Text="Hủy bỏ" CssClass="btn btn-outline-secondary px-3 me-2" OnClick="btnCancelVoucher_Click" />
            <asp:Button ID="btnSaveVoucher" runat="server" Text="LƯU MÃ GIẢM GIÁ" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none;" OnClick="btnSaveVoucher_Click" />
        </div>
    </asp:Panel>
</asp:Content>