<%@ Page Title="Tin Nhắn Hỗ Trợ" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageMessages.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageMessages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Tin Nhắn Tư Vấn Trực Tuyến</h4>
            <small class="text-muted">Tiếp nhận yêu cầu tư vấn hoa tươi từ khách hàng qua website</small>
        </div>
    </div>

    <div class="admin-card">
        <asp:GridView ID="gvMessages" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None">
            <Columns>
                <asp:BoundField DataField="MaTinNhan" HeaderText="ID" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold" />
                <asp:BoundField DataField="HoTenKhach" HeaderText="Họ tên khách" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold" />
                <asp:BoundField DataField="SdtKhach" HeaderText="Số điện thoại" HeaderStyle-CssClass="text-muted text-primary fw-bold" />
                <asp:BoundField DataField="NoiDung" HeaderText="Nội dung cần tư vấn" HeaderStyle-CssClass="text-muted" />
                <asp:BoundField DataField="PhiaShopTraLoi" HeaderText="Phản hồi từ shop" HeaderStyle-CssClass="text-muted fst-italic" />
                <asp:TemplateField HeaderText="Thời gian gửi" HeaderStyle-CssClass="text-muted">
                    <ItemTemplate><%# Convert.ToDateTime(Eval("NgayGui")).ToString("dd/MM/yyyy HH:mm") %></ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
