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
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Danh Sách Bó Hoa Tươi</h4>
            <small class="text-muted">Quản lý giá, mô tả, hình ảnh và danh sách loài hoa cấu thành</small>
        </div>
        <asp:Button ID="btnShowAddModal" runat="server" Text="+ THÊM BÓ HOA MỚI" CssClass="btn btn-dark px-4 py-2" style="background-color: #872F35; border: none; border-radius: 10px; font-weight: 600;" OnClick="btnShowAddModal_Click" />
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success py-2 mb-3">
        <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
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

    <asp:Panel ID="pnlEditForm" runat="server" Visible="false" CssClass="admin-card mt-4 border-2" style="border-color: #C9A961;">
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
                <div class="d-flex align-items-center gap-3 p-3 rounded-3" style="background-color: #FAF6F0; border: 1px solid #E5DCCF;">
                    <div class="img-preview-box">
                        <asp:Image ID="imgPreview" runat="server" ImageUrl="~/Content/images/rose.jpg" />
                    </div>
                    <div class="flex-grow-1">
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
                                        <input type="checkbox" name="chkFlower" value='<%# Eval("MaLoaiHoa") %>' class="form-check-input" />
                                        <div class="flex-grow-1" style="font-size: 13px;">
                                            <strong><%# Eval("TenLoaiHoa") %></strong>
                                        </div>
                                        <div style="width: 70px;">
                                            <input type="number" name='txtStem_<%# Eval("MaLoaiHoa") %>' class="form-control form-control-sm text-center" value="5" min="1" max="100" />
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

        <div class="text-end mt-4">
            <asp:Button ID="btnCancelEdit" runat="server" Text="Hủy bỏ" CssClass="btn btn-outline-secondary px-3 me-2" style="border-radius: 10px;" OnClick="btnCancelEdit_Click" />
            <asp:Button ID="btnSaveBouquet" runat="server" Text="LƯU BÓ HOA" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none; border-radius: 10px; font-weight: 600;" OnClick="btnSaveBouquet_Click" />
        </div>
    </asp:Panel>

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
    </script>
</asp:Content>