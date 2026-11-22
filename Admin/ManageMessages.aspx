<%@ Page Title="Tin Nhắn Hỗ Trợ" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageMessages.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageMessages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Tin Nhắn Tư Vấn Trực Tuyến</h4>
            <small class="text-muted">Tiếp nhận và phản hồi yêu cầu tư vấn hoa tươi từ khách hàng qua website</small>
        </div>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success py-2 mb-3">
        <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
    </asp:Panel>

    <div class="admin-card">
        <div class="table-responsive">
            <asp:GridView ID="gvMessages" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None" OnRowCommand="gvMessages_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaTinNhan" HeaderText="ID" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:BoundField DataField="HoTenKhach" HeaderText="Họ tên khách" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:BoundField DataField="SdtKhach" HeaderText="Số điện thoại" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-primary fw-bold text-nowrap" />
                    <asp:BoundField DataField="NoiDung" HeaderText="Nội dung cần tư vấn" HeaderStyle-CssClass="text-muted text-nowrap" />
                    <asp:TemplateField HeaderText="Phản hồi từ shop" HeaderStyle-CssClass="text-muted text-nowrap">
                        <ItemTemplate>
                            <%# string.IsNullOrEmpty(Eval("PhiaShopTraLoi").ToString()) ? "<span class='text-muted fst-italic'>Chưa có nội dung phản hồi</span>" : Eval("PhiaShopTraLoi").ToString() %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Trạng thái" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <span class='fw-bold <%# !string.IsNullOrEmpty(Eval("PhiaShopTraLoi").ToString()) ? "text-success" : "text-warning" %>'>
                                <%# !string.IsNullOrEmpty(Eval("PhiaShopTraLoi").ToString()) ? "Đã phản hồi" : "Chờ phản hồi" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Thời gian gửi" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate><%# Convert.ToDateTime(Eval("NgayGui")).ToString("dd/MM/yyyy HH:mm") %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end text-nowrap" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate>
                            <div class="d-inline-flex gap-1 align-items-center">
                                <asp:LinkButton ID="btnReply" runat="server" CommandName="ReplyMsg" CommandArgument='<%# Eval("MaTinNhan") %>' CssClass="btn btn-sm btn-outline-dark" style="border-radius: 6px; font-size: 11px; width: 82px;">
                                    Trả lời
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteMsg" CommandArgument='<%# Eval("MaTinNhan") %>' CssClass="btn btn-sm btn-outline-danger" style="border-radius: 6px; font-size: 11px; width: 62px;" OnClientClick="return confirm('Bạn có chắc chắn muốn xóa tin nhắn tư vấn này?');">
                                    Xóa
                                </asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <asp:Panel ID="pnlReplyForm" runat="server" Visible="false" CssClass="admin-card mt-4 border-2" style="border-color: #D1B073;">
        <h5 class="fw-bold mb-3" style="color: #7A3B3B;">
            Phản Hồi Khách Hàng #<asp:Literal ID="litReplyId" runat="server"></asp:Literal>
        </h5>
        <asp:HiddenField ID="hfMessageId" runat="server" Value="0" />

        <div class="row g-3">
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Khách hàng</label>
                <asp:TextBox ID="txtCustomerInfo" runat="server" CssClass="form-control bg-light" ReadOnly="true"></asp:TextBox>
            </div>
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Thời gian gửi yêu cầu</label>
                <asp:TextBox ID="txtSentTime" runat="server" CssClass="form-control bg-light" ReadOnly="true"></asp:TextBox>
            </div>
            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Nội dung khách hàng cần tư vấn</label>
                <asp:TextBox ID="txtCustomerContent" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control bg-light" ReadOnly="true"></asp:TextBox>
            </div>
            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Nội dung phản hồi từ HAUTE Flowers *</label>
                <asp:TextBox ID="txtShopReply" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" placeholder="Nhập lời tư vấn gợi ý mẫu hoa, báo giá hoặc hướng dẫn cho khách hàng..."></asp:TextBox>
            </div>
        </div>

        <div class="text-end mt-4">
            <asp:Button ID="btnCancelReply" runat="server" Text="Đóng" CssClass="btn btn-outline-secondary px-3 me-2" OnClick="btnCancelReply_Click" />
            <asp:Button ID="btnSendReply" runat="server" Text="LƯU PHẢN HỒI" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none;" OnClick="btnSendReply_Click" />
        </div>
    </asp:Panel>
</asp:Content>