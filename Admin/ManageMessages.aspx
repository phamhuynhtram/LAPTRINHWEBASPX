<%@ Page Title="Tin Nhắn Hỗ Trợ" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageMessages.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageMessages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .haute-modal-backdrop {
            position: fixed;
            inset: 0;
            background: rgba(34, 21, 16, 0.35);
            z-index: 9999;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            animation: hauteFadeIn 0.25s ease forwards;
        }
        .haute-modal-card {
            position: relative;
            width: 100%;
            max-width: 420px;
            background: linear-gradient(180deg, #FFFDF9 0%, #FAF5EE 100%);
            border: 1px solid #D8C092;
            border-radius: 22px;
            padding: 34px 30px 28px;
            text-align: center;
            box-shadow: 0 20px 50px rgba(34, 21, 16, 0.18);
            animation: hautePopUp 0.28s cubic-bezier(0.16, 1, 0.3, 1) forwards;
        }
        .haute-modal-close {
            position: absolute;
            top: 14px;
            right: 16px;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            border: 1px solid #E8DDD0;
            background: #FFFFFF;
            color: #6E5A52;
            font-size: 18px;
            line-height: 1;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .haute-modal-close:hover {
            background: #872F35;
            border-color: #872F35;
            color: #FFFFFF;
        }
        .haute-modal-icon {
            width: 58px;
            height: 58px;
            margin: 0 auto 14px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .haute-modal-icon.success {
            background: #F9F2E7;
            border: 1px solid #C9A961;
            color: #7A3B3B;
        }
        .haute-modal-icon.error {
            background: #FDF1F0;
            border: 1px solid #D98A8A;
            color: #9E2A2B;
        }
        .haute-modal-eyebrow {
            font-size: 10.5px;
            font-weight: 700;
            letter-spacing: 2.2px;
            text-transform: uppercase;
            color: #9C7228;
            margin-bottom: 6px;
        }
        .haute-modal-title {
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 1.45rem;
            font-weight: 700;
            color: #2A1B14;
            margin-bottom: 10px;
        }
        .haute-modal-divider {
            width: 48px;
            height: 1px;
            background: #D1B073;
            margin: 0 auto 14px;
        }
        .haute-modal-msg {
            font-size: 14px;
            color: #5E4D48;
            line-height: 1.65;
            margin-bottom: 24px;
        }
        .haute-modal-ok {
            min-width: 140px;
            padding: 10px 28px;
            border-radius: 12px;
            border: none;
            background-color: #872F35;
            color: #FFFFFF;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: 0 6px 16px rgba(135, 47, 53, 0.25);
        }
        .haute-modal-ok:hover {
            background-color: #6E2328;
            transform: translateY(-1px);
        }
        .admin-form-gradient-border {
            background: linear-gradient(#FFFFFF, #FFFFFF) padding-box,
                        linear-gradient(135deg, #EADBC8 0%, #C5A059 50%, #EADBC8 100%) border-box;
            border: 1px solid transparent !important;
            border-radius: 16px;
            box-shadow: 0 12px 32px rgba(74, 50, 34, 0.05);
        }
        .messages-admin-table th:nth-child(4),
        .messages-admin-table td:nth-child(4) {
            min-width: 190px;
            max-width: 280px;
            white-space: normal;
            word-break: break-word;
            line-height: 1.5;
        }
        .messages-admin-table th:nth-child(5),
        .messages-admin-table td:nth-child(5) {
            min-width: 240px;
            max-width: 340px;
            white-space: normal;
            word-break: break-word;
            line-height: 1.5;
        }
        @keyframes hauteFadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        @keyframes hautePopUp {
            from { opacity: 0; transform: translateY(14px) scale(0.96); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <asp:UpdatePanel ID="upMessages" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4 admin-page-header">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Tin Nhắn Tư Vấn Trực Tuyến</h4>
            <small class="text-muted">Tiếp nhận và phản hồi yêu cầu tư vấn hoa tươi từ khách hàng qua website</small>
        </div>
    </div>

    <asp:Panel ID="pnlNotifyModal" runat="server" Visible="false">
        <div id="hauteNotifyBackdrop" class="haute-modal-backdrop" onclick="if(event.target === this) closeHauteNotifyModal();">
            <div class="haute-modal-card">
                <button type="button" class="haute-modal-close" aria-label="Đóng" onclick="closeHauteNotifyModal()">&times;</button>

                <asp:Panel ID="pnlIconSuccess" runat="server" CssClass="haute-modal-icon success">
                    <svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="20 6 9 17 4 12" />
                    </svg>
                </asp:Panel>

                <asp:Panel ID="pnlIconError" runat="server" Visible="false" CssClass="haute-modal-icon error">
                    <svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10" /><line x1="12" y1="8" x2="12" y2="12" /><line x1="12" y1="16" x2="12.01" y2="16" />
                    </svg>
                </asp:Panel>

                <div class="haute-modal-eyebrow">HAUTE ATELIER</div>
                <div class="haute-modal-title">
                    <asp:Literal ID="litModalTitle" runat="server">Hoàn Tất Thao Tác</asp:Literal>
                </div>
                <div class="haute-modal-divider"></div>
                <div class="haute-modal-msg">
                    <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
                </div>

                <button type="button" class="haute-modal-ok" onclick="closeHauteNotifyModal()">OK</button>
            </div>
        </div>
    </asp:Panel>

    <div class="admin-card">
        <div class="table-responsive">
            <asp:GridView ID="gvMessages" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle messages-admin-table" GridLines="None" OnRowCommand="gvMessages_RowCommand">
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

    <asp:Panel ID="pnlReplyForm" runat="server" Visible="false" CssClass="admin-card mt-4 admin-form-gradient-border">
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

        <div class="text-end mt-4 admin-form-actions">
            <asp:Button ID="btnCancelReply" runat="server" Text="Đóng" CssClass="btn btn-outline-secondary px-3 me-2" OnClick="btnCancelReply_Click" />
            <asp:Button ID="btnSendReply" runat="server" Text="LƯU PHẢN HỒI" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none;" OnClick="btnSendReply_Click" />
        </div>
    </asp:Panel>
        </ContentTemplate>
    </asp:UpdatePanel>

    <script>
//@ts-nocheck
function closeHauteNotifyModal() {
    var modal = document.getElementById('hauteNotifyBackdrop');
    if (modal) {
        modal.style.display = 'none';
    }
}

document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') {
        closeHauteNotifyModal();
    }
});
</script>
</asp:Content>