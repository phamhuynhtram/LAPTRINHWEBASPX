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

        .flowers-admin-table {
            table-layout: fixed;
            width: 100%;
        }
        .flowers-admin-table th:nth-child(1),
        .flowers-admin-table td:nth-child(1) { width: 45px; }
        .flowers-admin-table th:nth-child(2),
        .flowers-admin-table td:nth-child(2) { width: 72px; }
        .flowers-admin-table th:nth-child(3),
        .flowers-admin-table td:nth-child(3) { width: 17%; }
        .flowers-admin-table th:nth-child(4),
        .flowers-admin-table td:nth-child(4) { width: 16%; }
        .flowers-admin-table th:nth-child(5),
        .flowers-admin-table td:nth-child(5) { width: 16%; }
        .flowers-admin-table th:nth-child(6),
        .flowers-admin-table td:nth-child(6) {
            width: auto;
            white-space: normal;
            line-height: 1.55;
            padding-right: 18px;
        }
        .flowers-admin-table th:nth-child(7),
        .flowers-admin-table td:nth-child(7) { width: 122px; }

        .flowers-admin-table td:nth-child(3),
        .flowers-admin-table td:nth-child(4),
        .flowers-admin-table td:nth-child(5) {
            overflow: hidden;
            text-overflow: ellipsis;
        }

        @media (max-width: 991.98px) {
            .flowers-admin-table {
                table-layout: auto;
                min-width: 780px;
            }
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
            background: linear-gradient(#FFFFFF, #FFFFFF) padding-box,
                        linear-gradient(135deg, #EADBC8 0%, #C5A059 50%, #EADBC8 100%) border-box;
            border: 1px solid transparent !important;
            border-radius: 16px;
            box-shadow: 0 12px 32px rgba(74, 50, 34, 0.05);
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
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4 admin-page-header">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Danh Sách Các Loài Hoa Lẻ &amp; Ý Nghĩa</h4>
            <small class="text-muted">Các loài hoa dùng để phối cắm vào các bó hoa nghệ thuật</small>
        </div>
        <asp:Button ID="btnShowAddFlower" runat="server" Text="+ THÊM LOÀI HOA MỚI" CssClass="btn btn-dark px-3 py-2" style="background-color: #872F35; border: none; border-radius: 10px;" OnClick="btnShowAddFlower_Click" />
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
            <asp:GridView ID="gvFlowers" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle flowers-admin-table" GridLines="None" OnRowCommand="gvFlowers_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaLoaiHoa" HeaderText="ID" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:TemplateField HeaderText="Hình ảnh" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <img src='<%# ResolveUrl(Eval("HinhAnh") == null || string.IsNullOrEmpty(Eval("HinhAnh").ToString()) ? "~/Content/images/rose.jpg" : Eval("HinhAnh").ToString()) %>' alt="Loài hoa" style="width: 50px; height: 50px; object-fit: cover; border-radius: 8px;" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="TenLoaiHoa" HeaderText="Tên loài hoa" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-dark text-nowrap" />
                    <asp:BoundField DataField="TenKhoaHoc" HeaderText="Tên khoa học" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:BoundField DataField="MauSacChinh" HeaderText="Màu sắc" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:BoundField DataField="YNghia" HeaderText="Ý nghĩa biểu tượng" HeaderStyle-CssClass="text-muted" />
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end text-nowrap" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate>
                            <div class="d-inline-flex gap-1 align-items-center">
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditFlower" CommandArgument='<%# Eval("MaLoaiHoa") %>' CssClass="btn btn-sm btn-outline-dark" style="border-radius: 6px; font-size: 11px; width: 52px;">
                                    Sửa
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteFlower" CommandArgument='<%# Eval("MaLoaiHoa") %>' CssClass="btn btn-sm btn-outline-danger" style="border-radius: 6px; font-size: 11px; width: 52px;" OnClientClick="return confirm('Bạn có chắc chắn muốn xóa loài hoa này?');">
                                    Xóa
                                </asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <asp:Panel ID="pnlEditFlower" runat="server" Visible="false" CssClass="admin-card mt-4 admin-form-gradient-border">
        <h5 class="fw-bold mb-3" style="color: #7A3B3B;">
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
        //@ts-nocheck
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

document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') {
        closeHauteNotifyModal();
    }
});
</script>
</asp:Content>