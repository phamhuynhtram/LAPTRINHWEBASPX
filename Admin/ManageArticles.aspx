<%@ Page Title="Quản Lý Mẹo Chăm Hoa" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageArticles.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageArticles" ValidateRequest="false" %>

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
    <asp:UpdatePanel ID="upArticles" runat="server" UpdateMode="Conditional">
        <Triggers>
            <asp:PostBackTrigger ControlID="btnSaveArticle" />
        </Triggers>
        <ContentTemplate>
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4 admin-page-header">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Cẩm Nang Chăm Sóc Hoa Tươi</h4>
            <small class="text-muted">Danh sách các bài viết hướng dẫn bí quyết giữ hoa tươi lâu</small>
        </div>
        <asp:Button ID="btnShowAddArticle" runat="server" Text="+ VIẾT BÀI MỚI" CssClass="btn btn-dark px-3 py-2" style="background-color: #872F35; border: none; border-radius: 10px;" OnClick="btnShowAddArticle_Click" />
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
            <asp:GridView ID="gvArticles" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None" OnRowCommand="gvArticles_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaBaiViet" HeaderText="ID" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:TemplateField HeaderText="Ảnh" HeaderStyle-CssClass="text-muted text-nowrap">
                        <ItemTemplate>
                            <img src='<%# ResolveUrl("~" + Eval("HinhAnh").ToString()) %>' alt="Thumb" style="width: 56px; height: 42px; object-fit: cover; border-radius: 6px; border: 1px solid #eee;" onerror="this.src='https://placehold.co/56x42?text=Hoa';" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="TieuDe" HeaderText="Tiêu đề bài viết" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold" />
                    <asp:BoundField DataField="TenLoaiHoa" HeaderText="Chủ đề / Loài hoa" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:BoundField DataField="LuotXem" HeaderText="Lượt xem" HeaderStyle-CssClass="text-muted text-center text-nowrap" ItemStyle-CssClass="text-center text-nowrap" />
                    <asp:TemplateField HeaderText="Ngày đăng" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate><%# Convert.ToDateTime(Eval("NgayTao")).ToString("dd/MM/yyyy") %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end text-nowrap" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate>
                            <div class="d-inline-flex gap-1 align-items-center">
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditArticle" CommandArgument='<%# Eval("MaBaiViet") %>' CssClass="btn btn-sm btn-outline-dark" style="border-radius: 6px; font-size: 11px; width: 62px;">
                                    Sửa
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteArticle" CommandArgument='<%# Eval("MaBaiViet") %>' CssClass="btn btn-sm btn-outline-danger" style="border-radius: 6px; font-size: 11px; width: 62px;" OnClientClick="return confirm('Bạn có chắc chắn muốn xóa bài viết này?');">
                                    Xóa
                                </asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <asp:Panel ID="pnlArticleForm" runat="server" Visible="false" CssClass="admin-card mt-4 admin-form-gradient-border">
        <h5 class="fw-bold mb-3" style="color: #7A3B3B;">
            <asp:Literal ID="litArticleFormTitle" runat="server">Thêm Mới Bài Viết Cẩm Nang</asp:Literal>
        </h5>
        <asp:HiddenField ID="hfArticleId" runat="server" Value="0" />
        <asp:HiddenField ID="hfOldImage" runat="server" Value="" />

        <div class="row g-3">
            <div class="col-12 col-md-8">
                <label class="form-label fw-bold" style="font-size: 13px;">Tiêu đề bài viết *</label>
                <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="VD: Bí quyết giữ hoa hồng tươi lâu suốt 2 tuần"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Chủ đề / Loài hoa áp dụng</label>
                <asp:DropDownList ID="ddlFlower" runat="server" CssClass="form-select"></asp:DropDownList>
            </div>

            <div class="col-12 col-md-8">
                <label class="form-label fw-bold" style="font-size: 13px;">Tóm tắt ngắn *</label>
                <asp:TextBox ID="txtSummary" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" placeholder="Mô tả ngắn gọn nội dung chính của bài viết..."></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Ảnh đại diện bài viết</label>
                <asp:FileUpload ID="fuArticleImage" runat="server" CssClass="form-control" accept="image/*" onchange="previewArticleImg(this)" />
                <div class="mt-2">
                    <img id="imgPreview" runat="server" src="https://placehold.co/120x80?text=Xem+truoc" alt="Preview" style="height: 60px; border-radius: 6px; border: 1px solid #ddd; object-fit: cover;" />
                </div>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Nội dung chi tiết bài viết *</label>
                <asp:TextBox ID="txtContent" runat="server" TextMode="MultiLine" Rows="8" CssClass="form-control" placeholder="Nhập nội dung hướng dẫn chi tiết từng bước chăm sóc hoa..."></asp:TextBox>
            </div>
        </div>

        <div class="text-end mt-4 admin-form-actions">
            <asp:Button ID="btnCancelArticle" runat="server" Text="Hủy bỏ" CssClass="btn btn-outline-secondary px-3 me-2" OnClick="btnCancelArticle_Click" />
            <asp:Button ID="btnSaveArticle" runat="server" Text="LƯU BÀI VIẾT" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none;" OnClick="btnSaveArticle_Click" />
        </div>
    </asp:Panel>
        </ContentTemplate>
    </asp:UpdatePanel>

    <script>
        //@ts-nocheck
        function previewArticleImg(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
            var img = document.getElementById('<%= imgPreview.ClientID %>');
            if (img) img.src = e.target.result;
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