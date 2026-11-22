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
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Danh Sách Các Loài Hoa Lẻ & Ý Nghĩa</h4>
            <small class="text-muted">Các loài hoa dùng để phối cắm vào các bó hoa nghệ thuật</small>
        </div>
        <asp:Button ID="btnShowAddFlower" runat="server" Text="+ THÊM LOÀI HOA MỚI" CssClass="btn btn-dark px-3 py-2" style="background-color: #872F35; border: none; border-radius: 10px;" OnClick="btnShowAddFlower_Click" />
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success py-2 mb-3">
        <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
    </asp:Panel>

    <div class="admin-card">
        <div class="table-responsive">
            <asp:GridView ID="gvFlowers" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None" OnRowCommand="gvFlowers_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaLoaiHoa" HeaderText="ID" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:TemplateField HeaderText="Hình ảnh" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <img src='<%# ResolveUrl(Eval("HinhAnh") == null || string.IsNullOrEmpty(Eval("HinhAnh").ToString()) ? "~/Content/images/rose.jpg" : Eval("HinhAnh").ToString()) %>' alt="Loài hoa" style="width: 50px; height: 50px; object-fit: cover; border-radius: 8px;" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="TenLoaiHoa" HeaderText="Tên loài hoa" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-dark text-nowrap" />
                    <asp:BoundField DataField="TenKhoaHoc" HeaderText="Tên khoa học" HeaderStyle-CssClass="text-muted fst-italic text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:BoundField DataField="MauSacChinh" HeaderText="Màu sắc" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                    <asp:BoundField DataField="YNghia" HeaderText="Ý nghĩa biểu tượng" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="w-50" HeaderStyle-Width="40%" />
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

    <asp:Panel ID="pnlEditFlower" runat="server" Visible="false" CssClass="admin-card mt-4 border-2" style="border-color: #D1B073;">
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
                <div class="d-flex align-items-center gap-3 p-3 rounded-3" style="background-color: #FAF6F0; border: 1px solid #E5DCCF;">
                    <div class="img-preview-box">
                        <asp:Image ID="imgFlowerPreview" runat="server" ImageUrl="~/Content/images/rose.jpg" />
                    </div>
                    <div class="flex-grow-1">
                        <asp:FileUpload ID="fuFlowerImage" runat="server" CssClass="form-control mb-1" accept=".jpg,.jpeg,.png,.webp,.gif" onchange="previewFlowerImage(this)" />
                        <small class="text-muted d-block">Hỗ trợ định dạng JPG, PNG, WEBP. Nếu đang sửa loài hoa, bỏ trống ô này nếu muốn giữ nguyên ảnh hiện tại.</small>
                    </div>
                </div>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Ý nghĩa văn học & biểu tượng *</label>
                <asp:TextBox ID="txtFlowerMeaning" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Hướng dẫn bảo quản riêng loài hoa này</label>
                <asp:TextBox ID="txtFlowerCare" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control"></asp:TextBox>
            </div>
        </div>

        <div class="text-end mt-4">
            <asp:Button ID="btnCancelFlower" runat="server" Text="Hủy bỏ" CssClass="btn btn-outline-secondary px-3 me-2" OnClick="btnCancelFlower_Click" />
            <asp:Button ID="btnSaveFlower" runat="server" Text="LƯU LOÀI HOA" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none;" OnClick="btnSaveFlower_Click" />
        </div>
    </asp:Panel>

    <script>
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
    </script>
</asp:Content>