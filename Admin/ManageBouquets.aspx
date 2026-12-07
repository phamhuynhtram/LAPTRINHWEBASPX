<%@ Page Title="Quản Lý Bó Hoa" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageBouquets.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageBouquets" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .flower-item-row {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 8px 12px;
            border-bottom: 1px dashed #E5DCCF;
        }
        .img-preview-box {
            width: 90px;
            height: 90px;
            border-radius: 12px;
            border: 1px dashed #C9A961;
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
    <asp:UpdatePanel ID="upBouquets" runat="server" UpdateMode="Conditional">
        <Triggers>
            <asp:PostBackTrigger ControlID="btnSaveBouquet" />
        </Triggers>
        <ContentTemplate>
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4 admin-page-header">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Danh Sách Bó Hoa Tươi</h4>
            <small class="text-muted">Quản lý giá, mô tả, hình ảnh và danh sách loài hoa cấu thành</small>
        </div>
        <asp:Button ID="btnShowAddModal" runat="server" Text="+ THÊM BÓ HOA MỚI" CssClass="btn btn-dark px-4 py-2" style="background-color: #872F35; border: none; border-radius: 10px; font-weight: 600;" OnClick="btnShowAddModal_Click" />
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
            <asp:GridView ID="gvBouquets" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None" OnRowCommand="gvBouquets_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaBoHoa" HeaderText="ID" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:TemplateField HeaderText="Hình ảnh" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <img src='<%# ResolveUrl(Eval("HinhAnhChinh").ToString()) %>' alt="Hoa" style="width: 50px; height: 50px; object-fit: cover; border-radius: 8px;" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="TenBoHoa" HeaderText="Tên bó hoa" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:BoundField DataField="TenDanhMuc" HeaderText="Danh mục" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:TemplateField HeaderText="Giá gốc" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <%# string.Format("{0:#,##0} đ", Eval("GiaGoc")) %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Giá khuyến mãi" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <%# Eval("GiaKhuyenMai") != null ? string.Format("{0:#,##0} đ", Eval("GiaKhuyenMai")) : "-" %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Nhan" HeaderText="Nhãn badge" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:BoundField DataField="SoLuotBan" HeaderText="Đã bán" HeaderStyle-CssClass="text-muted text-center text-nowrap" ItemStyle-CssClass="text-center text-nowrap" />
                    
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end text-nowrap" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate>
                            <div class="d-inline-flex gap-1 align-items-center">
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditItem" CommandArgument='<%# Eval("MaBoHoa") %>' CssClass="btn btn-sm btn-outline-dark" style="border-radius: 6px; font-size: 11px; width: 52px;">
                                    Sửa
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteItem" CommandArgument='<%# Eval("MaBoHoa") %>' CssClass="btn btn-sm btn-outline-danger" style="border-radius: 6px; font-size: 11px; width: 52px;" OnClientClick="return confirm('Bạn có chắc chắn muốn xóa mềm bó hoa này?');">
                                    Xóa
                                </asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <asp:Panel ID="pnlEditForm" runat="server" Visible="false" CssClass="admin-card mt-4 admin-form-gradient-border">
        <h5 class="fw-bold mb-3" style="color: #7A3B3B;">
            <asp:Literal ID="litFormTitle" runat="server">Thêm Mới Bó Hoa</asp:Literal>
        </h5>
        <asp:HiddenField ID="hfEditId" runat="server" Value="0" />
        <asp:HiddenField ID="hfCurrentImage" runat="server" Value="" />

        <div class="row g-3">
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Tên bó hoa *</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Ví dụ: Rose Bouquet"></asp:TextBox>
            </div>
            <div class="col-12 col-md-3">
                <label class="form-label fw-bold" style="font-size: 13px;">Danh mục *</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select"></asp:DropDownList>
            </div>
            <div class="col-12 col-md-3">
                <label class="form-label fw-bold" style="font-size: 13px;">Nhãn Badge</label>
                <asp:DropDownList ID="ddlBadge" runat="server" CssClass="form-select">
                    <asp:ListItem Text="-- Không gắn nhãn --" Value=""></asp:ListItem>
                    <asp:ListItem Text="Bestseller" Value="Bestseller"></asp:ListItem>
                    <asp:ListItem Text="Next Day Available" Value="Next Day Available"></asp:ListItem>
                    <asp:ListItem Text="Flash Sale" Value="Flash Sale"></asp:ListItem>
                    <asp:ListItem Text="Mới" Value="Mới"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Giá gốc (VNĐ) *</label>
                <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number" placeholder="550000"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Giá khuyến mãi (VNĐ)</label>
                <asp:TextBox ID="txtDiscountPrice" runat="server" CssClass="form-control" TextMode="Number" placeholder="Để trống nếu không giảm"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Kích thước</label>
                <asp:TextBox ID="txtDimensions" runat="server" CssClass="form-control" placeholder="Cao 50cm, Rộng 40cm"></asp:TextBox>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Hình ảnh bó hoa (Chọn từ máy tính) *</label>
                <div class="d-flex flex-column flex-sm-row align-items-start align-items-sm-center gap-3 p-3 rounded-3" style="background-color: #FAF6F0; border: 1px solid #E5DCCF;">
                    <div class="img-preview-box">
                        <asp:Image ID="imgPreview" runat="server" ImageUrl="~/Content/images/rose.jpg" />
                    </div>
                    <div class="flex-grow-1 w-100">
                        <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control mb-1" accept=".jpg,.jpeg,.png,.webp,.gif" onchange="previewSelectedImage(this)" />
                        <small class="text-muted d-block">Hỗ trợ định dạng JPG, PNG, WEBP. Nếu đang sửa bó hoa, bỏ trống ô này nếu muốn giữ nguyên ảnh hiện tại.</small>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Dịp tặng phù hợp</label>
                <asp:TextBox ID="txtOccasions" runat="server" CssClass="form-control" placeholder="Sinh nhật, Kỷ niệm, Khai trương..."></asp:TextBox>
            </div>
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Mô tả ngắn</label>
                <asp:TextBox ID="txtShortDesc" runat="server" CssClass="form-control" placeholder="Giới thiệu ngắn gọn hiển thị dưới tên bó hoa"></asp:TextBox>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Ý nghĩa bó hoa</label>
                <asp:TextBox ID="txtPoeticMeaning" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Thông điệp và ý nghĩa gửi gắm qua bó hoa..."></asp:TextBox>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Chi tiết tác phẩm</label>
                <asp:TextBox ID="txtFullDesc" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Mô tả chi tiết phong cách cắm, chất liệu giấy gói, nơ..."></asp:TextBox>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Hướng dẫn bảo quản riêng</label>
                <asp:TextBox ID="txtCareGuide" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" placeholder="Ví dụ: Cắt chéo cuống 45 độ, thay nước sạch mỗi ngày và để nơi thoáng mát."></asp:TextBox>
            </div>

            <div class="col-12">
                <div class="p-3 rounded-3" style="background-color: #FFFFF8; border: 1px solid #F0EBCE;">
                    <div class="fw-bold mb-2" style="color: #7A3B3B; font-size: 14px;">
                        Định Lượng Các Loài Hoa Cấu Thành Bó
                    </div>
                    <small class="text-muted d-block mb-3">Tích chọn loài hoa và điền số cành có trong bó hoa:</small>

                    <div class="row g-2">
                        <asp:Repeater ID="rptFlowerOptions" runat="server">
                            <ItemTemplate>
                                <div class="col-12 col-md-4">
                                    <div class="flower-item-row bg-white rounded border">
                                        <input type="checkbox" name="chkFlower" value='<%# Eval("MaLoaiHoa") %>' class="form-check-input" <%# Convert.ToBoolean(Eval("IsSelected")) ? "checked=\"checked\"" : "" %> />
                                        <div class="flex-grow-1" style="font-size: 13px; min-width: 0;">
                                            <strong><%# Eval("TenLoaiHoa") %></strong>
                                        </div>
                                        <div style="width: 70px;">
                                            <input type="number" name='txtStem_<%# Eval("MaLoaiHoa") %>' class="form-control form-control-sm text-center" value='<%# Eval("SoLuongCanh") %>' min="1" max="100" />
                                        </div>
                                        <small class="text-muted">cành</small>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>
        </div>

        <div class="text-end mt-4 admin-form-actions">
            <asp:Button ID="btnCancelEdit" runat="server" Text="Hủy bỏ" CssClass="btn btn-outline-secondary px-3 me-2" style="border-radius: 10px;" OnClick="btnCancelEdit_Click" />
            <asp:Button ID="btnSaveBouquet" runat="server" Text="LƯU BÓ HOA" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none; border-radius: 10px; font-weight: 600;" OnClick="btnSaveBouquet_Click" />
        </div>
    </asp:Panel>
        </ContentTemplate>
    </asp:UpdatePanel>

    <script>
// @ts-nocheck
        function previewSelectedImage(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
            var img = document.getElementById('<%= imgPreview.ClientID %>');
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