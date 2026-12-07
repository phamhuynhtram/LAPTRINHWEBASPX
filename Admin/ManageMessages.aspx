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
            position: relative;
            background: linear-gradient(#FFFFFF, #FFFFFF) padding-box,
                        linear-gradient(135deg, #EADBC8 0%, #C5A059 50%, #EADBC8 100%) border-box;
            border: 1px solid transparent !important;
            border-radius: 16px;
            box-shadow: 0 12px 32px rgba(74, 50, 34, 0.05);
        }
        .admin-form-close-btn {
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
            z-index: 2;
        }
        .admin-form-close-btn:hover {
            background: #872F35;
            border-color: #872F35;
            color: #FFFFFF;
        }
        .admin-form-gradient-border h5 {
            padding-right: 42px;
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
        .haute-action-bar {
            display: flex;
            flex-wrap: nowrap;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            margin-bottom: 14px;
        }
        .haute-action-left {
            display: flex;
            flex-wrap: nowrap;
            align-items: center;
            gap: 8px;
        }
        .haute-search-wrap {
            position: relative;
            width: 300px;
            flex-shrink: 0;
        }
        .haute-search-wrap svg {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            width: 14px;
            height: 14px;
            color: #9C8B7F;
            pointer-events: none;
        }
        .haute-control {
            width: 100%;
            height: 35px !important;
            border-radius: 9px !important;
            border: 1px solid #E5DCCF !important;
            background-color: #FFFFFF;
            color: #2A1B14;
            font-size: 13px !important;
            padding: 0 12px 0 34px;
            outline: none;
            box-shadow: none !important;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }
        .haute-control:focus {
            border-color: #C9A961 !important;
            box-shadow: 0 0 0 3px rgba(201, 169, 97, 0.14) !important;
        }
        select.haute-control {
            width: auto;
            min-width: 200px;
            padding: 0 32px 0 12px;
            cursor: pointer;
        }
        .haute-table {
            width: 100% !important;
            margin-bottom: 0 !important;
            font-size: 12.5px;
        }
        .haute-table th {
            font-size: 11.5px !important;
            font-weight: 600 !important;
            color: #7A6A61;
            letter-spacing: 0.35px;
            padding: 10px 6px !important;
            border-bottom: 1px solid #EDE6DC !important;
            white-space: nowrap;
        }
        .haute-table td {
            font-size: 12.5px;
            color: #4A3831;
            padding: 10px 6px !important;
            vertical-align: middle;
            border-bottom: 1px solid #F2ECE4 !important;
            white-space: normal;
            word-break: break-word;
        }
        .haute-table tr.haute-last-visible td {
            border-bottom: none !important;
        }
        .haute-table td.text-nowrap,
        .haute-table th.text-nowrap {
            white-space: nowrap !important;
        }
        .haute-table tr:hover {
            background-color: #FDFAF5;
        }
        .haute-table .lux-status,
        .admin-card .lux-status {
            display: inline-flex !important;
            align-items: center;
            justify-content: center;
            width: 96px !important;
            min-width: 96px !important;
            max-width: 96px !important;
            height: 20px !important;
            padding: 0 !important;
            border-radius: 4px !important;
            font-size: 9px !important;
            font-weight: 600 !important;
            letter-spacing: 0.35px !important;
            line-height: 1 !important;
            text-transform: uppercase !important;
            white-space: nowrap;
            box-sizing: border-box !important;
        }
        .haute-table .lux-status::before,
        .admin-card .lux-status::before {
            display: none !important;
        }
        .haute-table .lux-status.is-active,
        .haute-table .lux-status.badge-success,
        .admin-card .lux-status.is-active,
        .admin-card .lux-status.badge-success {
            background-color: #FAF6EE !important;
            color: #8A6824 !important;
            border: 1px solid #DFCCA4 !important;
        }
        .haute-table .lux-status.is-locked,
        .haute-table .lux-status.is-pending,
        .haute-table .lux-status.badge-danger,
        .admin-card .lux-status.is-locked,
        .admin-card .lux-status.is-pending,
        .admin-card .lux-status.badge-danger {
            background-color: #FAF1F1 !important;
            color: #872F35 !important;
            border: 1px solid #DFB8BB !important;
        }
        .haute-table .act-btn {
            width: 30px !important;
            height: 30px !important;
            min-width: 30px !important;
            padding: 0 !important;
            border-radius: 8px !important;
            display: inline-flex !important;
            align-items: center;
            justify-content: center;
            background-color: transparent !important;
            transition: all 0.18s ease;
        }
        .haute-table .act-btn svg {
            width: 13px !important;
            height: 13px !important;
        }
        .haute-table .act-reply {
            color: #8A6A2F !important;
            border-color: #DFCCA4 !important;
        }
        .haute-table .act-reply:hover {
            background-color: #C9A961 !important;
            border-color: #C9A961 !important;
            color: #FFFFFF !important;
            box-shadow: 0 6px 14px rgba(201, 169, 97, 0.30);
        }
        .haute-table .act-delete {
            color: #9E2A2B !important;
            border-color: #E3BFC1 !important;
        }
        .haute-table .act-delete:hover {
            background-color: #872F35 !important;
            border-color: #872F35 !important;
            color: #FFFFFF !important;
            box-shadow: 0 6px 14px rgba(135, 47, 53, 0.28);
        }
        .haute-empty-state {
            display: none;
            padding: 58px 20px 44px;
            text-align: center;
        }
        .haute-empty-icon {
            color: #C9A961;
            margin-bottom: 12px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }
        .haute-empty-title {
            font-size: 15px;
            font-weight: 700;
            color: #2A1B14;
            margin-bottom: 4px;
        }
        .haute-empty-desc {
            font-size: 13px;
            color: #8C7A70;
            margin-bottom: 0;
        }
        .haute-pager-bar {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            padding-top: 14px;
            margin-top: 6px;
            border-top: 1px solid #F0E8DC;
        }
        .haute-pager-info {
            font-size: 12px;
            color: #7D6B62;
        }
        .haute-pager-buttons {
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }
        .haute-page-btn {
            min-width: 30px;
            height: 30px;
            padding: 0 8px;
            border-radius: 7px;
            border: 1px solid #E5DCCF;
            background: #FFFFFF;
            color: #5E4D48;
            font-size: 12px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .haute-page-btn:hover:not(:disabled) {
            border-color: #C9A961;
            color: #8A6824;
            background: #FAF6EE;
        }
        .haute-page-btn.active {
            background: #872F35;
            border-color: #872F35;
            color: #FFFFFF;
            box-shadow: 0 4px 10px rgba(135, 47, 53, 0.22);
        }
        .haute-page-btn:disabled {
            opacity: 0.4;
            cursor: not-allowed;
        }
        @keyframes hauteFadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        @keyframes hautePopUp {
            from { opacity: 0; transform: translateY(14px) scale(0.96); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }
        @media (max-width: 767.98px) {
            .haute-action-bar,
            .haute-action-left {
                flex-wrap: wrap;
            }
            .haute-search-wrap {
                width: 100%;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <asp:UpdatePanel ID="upMessages" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
    <div class="haute-action-bar">
        <div class="haute-action-left">
            <div class="haute-search-wrap">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8" /><line x1="21" y1="21" x2="16.65" y2="16.65" /></svg>
                <input type="text" id="hauteMessagesSearch" class="haute-control" placeholder="Tìm theo tên, SĐT hoặc nội dung..." aria-label="Tìm kiếm tin nhắn" />
            </div>
            <select id="hauteMessagesStatus" class="haute-control" aria-label="Lọc theo trạng thái phản hồi">
                <option value="">Tất cả trạng thái</option>
                <option value="Đã phản hồi">Đã phản hồi</option>
                <option value="Chờ phản hồi">Chờ phản hồi</option>
            </select>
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

    <div class="admin-card haute-table-card" id="hauteMessagesCard">
        <div id="hauteMessagesTableWrap" class="table-responsive">
            <asp:GridView ID="gvMessages" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle messages-admin-table haute-table" GridLines="None" OnRowCommand="gvMessages_RowCommand">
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
                            <span class='lux-status <%# !string.IsNullOrEmpty(Eval("PhiaShopTraLoi").ToString()) ? "is-active" : "is-pending" %>'>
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
                                <asp:LinkButton ID="btnReply" runat="server" CommandName="ReplyMsg" CommandArgument='<%# Eval("MaTinNhan") %>' CssClass="act-btn act-reply" ToolTip="Trả lời khách hàng">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><polyline points="9 14 4 9 9 4" /><path d="M20 20v-7a4 4 0 0 0-4-4H4" /></svg>
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteMsg" CommandArgument='<%# Eval("MaTinNhan") %>' CssClass="act-btn act-delete" ToolTip="Xóa tin nhắn" OnClientClick="return confirm('Bạn có chắc chắn muốn xóa tin nhắn tư vấn này?');">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6" /><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2" /><line x1="10" y1="11" x2="10" y2="17" /><line x1="14" y1="11" x2="14" y2="17" /></svg>
                                </asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>

        <div class="haute-empty-state" id="hauteMessagesEmpty">
            <div class="haute-empty-icon">
                <svg xmlns="http://www.w3.org/2000/svg" width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="2.3" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(0 12 12)" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(72 12 12)" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(144 12 12)" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(216 12 12)" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(288 12 12)" />
                </svg>
            </div>
            <div class="haute-empty-title">Không tìm thấy tin nhắn nào phù hợp</div>
            <p class="haute-empty-desc">Hiện tại chưa có tin nhắn tư vấn nào khớp với từ khóa hoặc trạng thái phản hồi đã chọn.</p>
        </div>

        <div class="haute-pager-bar" id="hauteMessagesPager" style="display: none;">
            <span class="haute-pager-info" id="hauteMessagesInfo"></span>
            <div class="haute-pager-buttons">
                <button type="button" class="haute-page-btn" id="hauteMessagesPrev">&lsaquo;</button>
                <span class="haute-pager-buttons" id="hauteMessagesPages"></span>
                <button type="button" class="haute-page-btn" id="hauteMessagesNext">&rsaquo;</button>
            </div>
        </div>
    </div>

    <asp:Panel ID="pnlReplyForm" runat="server" Visible="false" CssClass="admin-card mt-4 admin-form-gradient-border">
        <button type="button" class="admin-form-close-btn" aria-label="Đóng" onclick="document.querySelector('[id$=btnCancelReply]').click(); return false;">&times;</button>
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
(function () {
    var PAGE_SIZE = 10;

    function byIdEnd(id) {
        return document.querySelector('[id$="' + id + '"]');
    }

    function normalize(text) {
        return (text || '').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/\s+/g, ' ').trim();
    }

    function initHauteTable() {
        var table = byIdEnd('gvMessages');
        if (!table) return;
        var tableWrap = byIdEnd('hauteMessagesTableWrap');
        var empty = byIdEnd('hauteMessagesEmpty');
        var pager = byIdEnd('hauteMessagesPager');
        var info = byIdEnd('hauteMessagesInfo');
        var pages = byIdEnd('hauteMessagesPages');
        var prev = byIdEnd('hauteMessagesPrev');
        var next = byIdEnd('hauteMessagesNext');
        var search = byIdEnd('hauteMessagesSearch');
        var status = byIdEnd('hauteMessagesStatus');
        if (!tableWrap || !empty || !pager || !info || !pages || !prev || !next) return;

        var allRows = Array.prototype.filter.call(table.querySelectorAll('tr'), function (tr) {
            return tr.querySelectorAll('td').length > 0;
        });
        var currentPage = 1;
        var filtered = allRows.slice();

        function apply() {
            var keyword = normalize(search ? search.value : '');
            var selectedStatus = normalize(status ? status.value : '');
            filtered = allRows.filter(function (row) {
                var matchKeyword = !keyword || normalize(row.textContent).indexOf(keyword) !== -1;
                var matchStatus = !selectedStatus || normalize(row.cells[5] ? row.cells[5].textContent : '') === selectedStatus;
                return matchKeyword && matchStatus;
            });
            currentPage = 1;
            render();
        }

        function render() {
            var total = filtered.length;
            var pageCount = Math.max(1, Math.ceil(total / PAGE_SIZE));
            if (currentPage > pageCount) currentPage = pageCount;
            allRows.forEach(function (row) {
                row.style.display = 'none';
                row.classList.remove('haute-last-visible');
            });
            if (total === 0) {
                tableWrap.style.display = 'none';
                empty.style.display = 'block';
                pager.style.display = 'none';
                return;
            }
            tableWrap.style.display = 'block';
            empty.style.display = 'none';
            pager.style.display = 'flex';
            var start = (currentPage - 1) * PAGE_SIZE;
            var end = Math.min(start + PAGE_SIZE, total);
            for (var i = start; i < end; i++) {
                filtered[i].style.display = '';
                if (i === end - 1) {
                    filtered[i].classList.add('haute-last-visible');
                }
            }
            info.textContent = 'Hiển thị ' + (start + 1) + '–' + end + ' trên tổng ' + total + ' tin nhắn';
            prev.disabled = currentPage === 1;
            next.disabled = currentPage === pageCount;
            pages.innerHTML = '';
            for (var p = 1; p <= pageCount; p++) {
                var button = document.createElement('button');
                button.type = 'button';
                button.className = 'haute-page-btn' + (p === currentPage ? ' active' : '');
                button.textContent = String(p);
                button.setAttribute('data-page', String(p));
                pages.appendChild(button);
            }
        }

        function go(page) {
            var pageCount = Math.max(1, Math.ceil(filtered.length / PAGE_SIZE));
            currentPage = Math.min(Math.max(page, 1), pageCount);
            render();
        }

        if (search) search.addEventListener('input', apply);
        if (status) status.addEventListener('change', apply);
        prev.addEventListener('click', function () { go(currentPage - 1); });
        next.addEventListener('click', function () { go(currentPage + 1); });
        pages.addEventListener('click', function (e) {
            var target = e.target;
            while (target && target !== pages) {
                if (target.getAttribute && target.getAttribute('data-page')) {
                    go(parseInt(target.getAttribute('data-page'), 10));
                    break;
                }
                target = target.parentNode;
            }
        });

        render();
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initHauteTable);
    } else {
        initHauteTable();
    }
    if (window.Sys && window.Sys.WebForms && window.Sys.WebForms.PageRequestManager) {
        window.Sys.WebForms.PageRequestManager.getInstance().add_endRequest(initHauteTable);
    }
})();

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