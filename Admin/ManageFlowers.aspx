<%@ Page Title="Quản Lý Loài Hoa Lẻ" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageFlowers.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageFlowers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .img-preview-box {
            width: 90px;
            height: 90px;
            border-radius: 12px;
            border: 1px dashed #D1B073;
            background-color: #FFFBF7;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            flex-shrink: 0;
        }
        .img-preview-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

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
            top: 16px;
            right: 18px;
            width: 34px;
            height: 34px;
            border-radius: 50%;
            border: 1px solid #DFD2C2;
            background-color: #FAF6F0;
            color: #6B442A !important;
            font-size: 20px;
            font-weight: 500;
            line-height: 1;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            text-decoration: none !important;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .admin-form-close-btn:hover {
            background-color: #6B442A;
            border-color: #6B442A;
            color: #FFFFFF !important;
        }
        .admin-filter-input,
        .admin-filter-select {
            height: 35px;
            padding-top: 0.25rem;
            padding-bottom: 0.25rem;
            border-color: #E5DCCF;
            border-radius: 9px;
            font-size: 13px;
            background-color: #FFFFFF;
            color: #2A1B14;
        }
        .admin-filter-input:focus,
        .admin-filter-select:focus {
            border-color: #C9A961;
            box-shadow: 0 0 0 0.2rem rgba(201, 169, 97, 0.18);
        }
        .btn-haute-add {
            height: 35px;
            padding: 0 18px;
            background: linear-gradient(135deg, #872F35 0%, #6E2328 100%);
            border: 1px solid #C9A961;
            border-radius: 9px;
            color: #FFFFFF !important;
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 0.8px;
            text-transform: uppercase;
            white-space: nowrap;
            box-shadow: 0 4px 12px rgba(135, 47, 53, 0.22);
            transition: all 0.2s ease;
        }
        .btn-haute-add:hover {
            background: linear-gradient(135deg, #98363D 0%, #7A272D 100%);
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(135, 47, 53, 0.3);
        }
        .flowers-admin-table {
            width: 100%;
            margin-bottom: 0;
            font-size: 12.5px;
        }
        .flowers-admin-table th {
            font-size: 11.5px;
            font-weight: 600;
            padding: 10px 6px !important;
            white-space: nowrap;
        }
        .flowers-admin-table td {
            padding: 9px 6px !important;
            line-height: 1.35;
        }
        .flowers-admin-table tr.haute-last-visible td {
            border-bottom: none !important;
        }
        .flowers-admin-table .col-name {
            min-width: 115px;
            max-width: 170px;
            white-space: normal;
            word-break: break-word;
        }
        .flowers-admin-table .col-sci {
            min-width: 110px;
            max-width: 165px;
            white-space: normal;
            word-break: break-word;
        }
        .flowers-admin-table .col-color {
            min-width: 90px;
            max-width: 135px;
            white-space: normal;
            word-break: break-word;
        }
        .flowers-admin-table .col-meaning {
            min-width: 185px;
            max-width: 280px;
            white-space: normal;
            word-break: break-word;
        }
        .flowers-admin-table .act-btn {
            width: 30px !important;
            height: 30px !important;
            padding: 0 !important;
        }
        .flowers-admin-table .act-btn svg {
            width: 13px !important;
            height: 13px !important;
        }
        .act-btn {
            background-color: transparent !important;
        }
        .act-btn.act-edit {
            color: #8A6A2F !important;
            border-color: #DFCCA4 !important;
        }
        .act-btn.act-edit:hover {
            background-color: #C9A961 !important;
            border-color: #C9A961 !important;
            color: #FFFFFF !important;
            box-shadow: 0 6px 14px rgba(201, 169, 97, 0.30);
        }
        .act-btn.act-delete {
            color: #9E2A2B !important;
            border-color: #E3BFC1 !important;
        }
        .act-btn.act-delete:hover {
            background-color: #872F35 !important;
            border-color: #872F35 !important;
            color: #FFFFFF !important;
            box-shadow: 0 6px 14px rgba(135, 47, 53, 0.28);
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
        .haute-pager-btns {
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
            background-color: #FFFFFF;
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
            background-color: #FAF6EE;
        }
        .haute-page-btn.active {
            background-color: #872F35;
            border-color: #872F35;
            color: #FFFFFF;
            box-shadow: 0 4px 10px rgba(135, 47, 53, 0.22);
        }
        .haute-page-btn:disabled {
            opacity: 0.4;
            cursor: not-allowed;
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
        .haute-empty-divider {
            height: 1px;
            background-color: #EDE6DC;
            margin-top: 44px;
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
    <asp:UpdatePanel ID="upFlowers" runat="server" UpdateMode="Conditional">
        <Triggers>
            <asp:PostBackTrigger ControlID="btnSaveFlower" />
        </Triggers>
        <ContentTemplate>
    <div class="d-flex flex-wrap flex-xl-nowrap justify-content-between align-items-center gap-2 mb-3 admin-page-header">
        <div class="d-flex flex-wrap flex-md-nowrap align-items-center gap-2">
            <div class="position-relative" style="width: 280px;">
                <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#8C7A70" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="position: absolute; left: 12px; top: 50%; transform: translateY(-50%); pointer-events: none;">
                    <circle cx="11" cy="11" r="8" /><line x1="21" y1="21" x2="16.65" y2="16.65" />
                </svg>
                <input type="text" id="txtSearchFlower" class="form-control admin-filter-input ps-5" placeholder="Tìm tên loài hoa, tên khoa học..." oninput="filterFlowerTable(true)" />
            </div>

            <select id="ddlFilterFlowerColor" class="form-select admin-filter-select" style="width: auto; min-width: 215px;" onchange="filterFlowerTable(true)">
                <option value="">Tất cả tông màu</option>
            </select>
        </div>

        <asp:Button ID="btnShowAddFlower" runat="server" Text="+ THÊM LOÀI HOA MỚI" CssClass="btn btn-haute-add flex-shrink-0" OnClick="btnShowAddFlower_Click" />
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
        <div id="flowerTableWrapper" class="table-responsive">
            <asp:GridView ID="gvFlowers" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle flowers-admin-table" GridLines="None" OnRowCommand="gvFlowers_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaLoaiHoa" HeaderText="ID" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:TemplateField HeaderText="Ảnh" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <img src='<%# ResolveUrl(Eval("HinhAnh") == null || string.IsNullOrEmpty(Eval("HinhAnh").ToString()) ? "~/Content/images/rose.jpg" : Eval("HinhAnh").ToString()) %>' alt="Loài hoa" style="width: 40px; height: 40px; object-fit: cover; border-radius: 7px;" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="TenLoaiHoa" HeaderText="Tên loài hoa" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold text-dark col-name" />
                    <asp:BoundField DataField="TenKhoaHoc" HeaderText="Tên khoa học" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fst-italic col-sci" />
                    <asp:BoundField DataField="MauSacChinh" HeaderText="Màu sắc" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="col-color" />
                    <asp:BoundField DataField="YNghia" HeaderText="Ý nghĩa biểu tượng" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="col-meaning" />
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate>
                            <div class="d-inline-flex gap-1 align-items-center">
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditFlower" CommandArgument='<%# Eval("MaLoaiHoa") %>' CssClass="act-btn act-edit" ToolTip="Sửa loài hoa">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M17 3a2.828 2.828 0 1 1 4 4L7.5 20.5 2 22l1.5-5.5L17 3z" /></svg>
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteFlower" CommandArgument='<%# Eval("MaLoaiHoa") %>' CssClass="act-btn act-delete" ToolTip="Xóa loài hoa" OnClientClick="return confirm('Bạn có chắc chắn muốn xóa loài hoa này?');">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6" /><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2" /><line x1="10" y1="11" x2="10" y2="17" /><line x1="14" y1="11" x2="14" y2="17" /></svg>
                                </asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>

        <div id="flowerEmptyState" class="haute-empty-state">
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
            <div class="haute-empty-title">Không tìm thấy loài hoa nào phù hợp</div>
            <p class="haute-empty-desc">Hiện tại chưa có loài hoa nào khớp với từ khóa hoặc tông màu đã chọn.</p>
            <div class="haute-empty-divider"></div>
        </div>

        <div id="flowerPagerBar" class="haute-pager-bar">
            <div id="flowerPagerInfo" class="haute-pager-info"></div>
            <div id="flowerPagerBtns" class="haute-pager-btns"></div>
        </div>
    </div>

    <asp:Panel ID="pnlEditFlower" runat="server" Visible="false" CssClass="admin-card mt-4 admin-form-gradient-border">
        <asp:LinkButton ID="btnCloseFlowerTop" runat="server" CssClass="admin-form-close-btn" ToolTip="Đóng" OnClick="btnCancelFlower_Click">&times;</asp:LinkButton>
        <h5 class="fw-bold mb-3 pe-5" style="color: #7A3B3B;">
            <asp:Literal ID="litFlowerFormTitle" runat="server">Thêm Loài Hoa</asp:Literal>
        </h5>
        <asp:HiddenField ID="hfFlowerId" runat="server" Value="0" />
        <asp:HiddenField ID="hfCurrentFlowerImg" runat="server" Value="" />

        <div class="row g-3">
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Tên loài hoa *</label>
                <asp:TextBox ID="txtFlowerName" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Tên khoa học quốc tế</label>
                <asp:TextBox ID="txtScientificName" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Tông màu sắc chính</label>
                <asp:TextBox ID="txtColor" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Hình ảnh loài hoa *</label>
                <div class="d-flex flex-column flex-sm-row align-items-start align-items-sm-center gap-3 p-3 rounded-3" style="background-color: #FAF6F0; border: 1px solid #E5DCCF;">
                    <div class="img-preview-box">
                        <asp:Image ID="imgFlowerPreview" runat="server" ImageUrl="~/Content/images/rose.jpg" />
                    </div>
                    <div class="flex-grow-1 w-100">
                        <asp:FileUpload ID="fuFlowerImage" runat="server" CssClass="form-control mb-1" accept=".jpg,.jpeg,.png,.webp,.gif" onchange="previewFlowerImage(this)" />
                        <small class="text-muted d-block">Hỗ trợ định dạng JPG, PNG, WEBP. Nếu đang sửa loài hoa, bỏ trống ô này nếu muốn giữ nguyên ảnh hiện tại.</small>
                    </div>
                </div>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Ý nghĩa văn học &amp; biểu tượng *</label>
                <asp:TextBox ID="txtFlowerMeaning" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Hướng dẫn bảo quản riêng loài hoa này</label>
                <asp:TextBox ID="txtFlowerCare" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control"></asp:TextBox>
            </div>
        </div>

        <div class="text-end mt-4 admin-form-actions">
            <asp:Button ID="btnCancelFlower" runat="server" Text="Hủy bỏ" CssClass="btn btn-outline-secondary px-3 me-2" OnClick="btnCancelFlower_Click" />
            <asp:Button ID="btnSaveFlower" runat="server" Text="LƯU LOÀI HOA" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none;" OnClick="btnSaveFlower_Click" />
        </div>
    </asp:Panel>
        </ContentTemplate>
    </asp:UpdatePanel>

    <script>
// @ts-nocheck
        var flowerPageSize = 10;
        var flowerCurrentPage = 1;

        function previewFlowerImage(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    var img = document.getElementById('<%= imgFlowerPreview.ClientID %>');
                    if (img) {
                        img.src = e.target.result;
                    }
                };
                reader.readAsDataURL(input.files[0]);
            }
        }

        function closeHauteNotifyModal() {
            var modal = document.getElementById('hauteNotifyBackdrop');
            if (modal) {
                modal.style.display = 'none';
            }
        }

        function normalizeText(str) {
            return (str || '').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/g, 'd').trim();
        }

        function populateFlowerColorFilter() {
            var grid = document.getElementById('<%= gvFlowers.ClientID %>');
            var ddlColor = document.getElementById('ddlFilterFlowerColor');
            if (!grid || !ddlColor) return;

            var currentVal = ddlColor.value;
            var colors = new Set();
            var rows = grid.querySelectorAll('tr');

            for (var i = 1; i < rows.length; i++) {
                var cells = rows[i].cells;
                if (cells && cells.length >= 5) {
                    var colorText = cells[4].innerText.replace(/\u00a0/g, '').trim();
                    if (colorText) {
                        colors.add(colorText);
                    }
                }
            }

            ddlColor.innerHTML = '<option value="">Tất cả tông màu</option>';
            colors.forEach(function (c) {
                var opt = document.createElement('option');
                opt.value = c;
                opt.textContent = c;
                ddlColor.appendChild(opt);
            });

            if (currentVal && colors.has(currentVal)) {
                ddlColor.value = currentVal;
            }
        }

        function goToFlowerPage(page) {
            flowerCurrentPage = page;
            filterFlowerTable(false);
        }

        function renderFlowerPagination(totalItems, totalPages) {
            var pagerBar = document.getElementById('flowerPagerBar');
            var infoEl = document.getElementById('flowerPagerInfo');
            var btnsEl = document.getElementById('flowerPagerBtns');
            var emptyEl = document.getElementById('flowerEmptyState');
            var tableWrap = document.getElementById('flowerTableWrapper');
            if (!pagerBar || !infoEl || !btnsEl) return;

            if (totalItems === 0) {
                pagerBar.style.display = 'none';
                if (tableWrap) tableWrap.style.display = 'none';
                if (emptyEl) emptyEl.style.display = 'block';
                return;
            }

            if (emptyEl) emptyEl.style.display = 'none';
            if (tableWrap) tableWrap.style.display = 'block';
            pagerBar.style.display = 'flex';
            var startIdx = (flowerCurrentPage - 1) * flowerPageSize + 1;
            var endIdx = Math.min(flowerCurrentPage * flowerPageSize, totalItems);
            infoEl.textContent = 'Hiển thị ' + startIdx + '–' + endIdx + ' trên tổng ' + totalItems + ' loài hoa';

            btnsEl.innerHTML = '';

            var prevBtn = document.createElement('button');
            prevBtn.type = 'button';
            prevBtn.className = 'haute-page-btn';
            prevBtn.innerHTML = '&lsaquo;';
            prevBtn.disabled = flowerCurrentPage <= 1;
            prevBtn.onclick = function () { goToFlowerPage(flowerCurrentPage - 1); };
            btnsEl.appendChild(prevBtn);

            for (var p = 1; p <= totalPages; p++) {
                var pageBtn = document.createElement('button');
                pageBtn.type = 'button';
                pageBtn.className = 'haute-page-btn' + (p === flowerCurrentPage ? ' active' : '');
                pageBtn.textContent = p;
                pageBtn.onclick = (function (pageNum) {
                    return function () { goToFlowerPage(pageNum); };
                })(p);
                btnsEl.appendChild(pageBtn);
            }

            var nextBtn = document.createElement('button');
            nextBtn.type = 'button';
            nextBtn.className = 'haute-page-btn';
            nextBtn.innerHTML = '&rsaquo;';
            nextBtn.disabled = flowerCurrentPage >= totalPages;
            nextBtn.onclick = function () { goToFlowerPage(flowerCurrentPage + 1); };
            btnsEl.appendChild(nextBtn);
        }

        function filterFlowerTable(resetPage) {
    var grid = document.getElementById('<%= gvFlowers.ClientID %>');
    if (!grid) return;

    if (resetPage) {
        flowerCurrentPage = 1;
    }

    var searchInput = document.getElementById('txtSearchFlower');
    var ddlColor = document.getElementById('ddlFilterFlowerColor');

    var keyword = normalizeText(searchInput ? searchInput.value : '');
    var selectedColor = ddlColor ? ddlColor.value : '';

    var rows = grid.querySelectorAll('tr');
    var matchedRows = [];

    for (var i = 1; i < rows.length; i++) {
        rows[i].classList.remove('haute-last-visible');
        var cells = rows[i].cells;
        if (!cells || cells.length < 6) continue;

        var nameText = normalizeText(cells[2].innerText);
        var sciText = normalizeText(cells[3].innerText);
        var colorRaw = cells[4].innerText.replace(/\u00a0/g, '').trim();
        var meaningText = normalizeText(cells[5].innerText);

        var matchKeyword = !keyword || nameText.indexOf(keyword) !== -1 || sciText.indexOf(keyword) !== -1 || meaningText.indexOf(keyword) !== -1;
        var matchColor = !selectedColor || colorRaw === selectedColor;

        if (matchKeyword && matchColor) {
            matchedRows.push(rows[i]);
        } else {
            rows[i].style.display = 'none';
        }
    }

    var totalItems = matchedRows.length;
    var totalPages = Math.max(1, Math.ceil(totalItems / flowerPageSize));
    if (flowerCurrentPage > totalPages) {
        flowerCurrentPage = totalPages;
    }

    var start = (flowerCurrentPage - 1) * flowerPageSize;
    var end = Math.min(start + flowerPageSize, totalItems);

    for (var j = 0; j < matchedRows.length; j++) {
        if (j >= start && j < end) {
            matchedRows[j].style.display = '';
            if (j === end - 1) {
                matchedRows[j].classList.add('haute-last-visible');
            }
        } else {
            matchedRows[j].style.display = 'none';
        }
    }

    renderFlowerPagination(totalItems, totalPages);
}

document.addEventListener('DOMContentLoaded', function () {
    populateFlowerColorFilter();
    filterFlowerTable(true);
});

if (typeof Sys !== 'undefined' && Sys.WebForms && Sys.WebForms.PageRequestManager) {
    Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
        populateFlowerColorFilter();
        filterFlowerTable(false);
    });
}

document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') {
        closeHauteNotifyModal();
    }
});
</script>
</asp:Content>