<%@ Page Title="Quản Lý Mẹo Chăm Hoa" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageArticles.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageArticles" ValidateRequest="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Cẩm Nang Chăm Sóc Hoa Tươi</h4>
            <small class="text-muted">Danh sách các bài viết hướng dẫn bí quyết giữ hoa tươi lâu</small>
        </div>
        <asp:Button ID="btnShowAddArticle" runat="server" Text="+ VIẾT BÀI MỚI" CssClass="btn btn-dark px-3 py-2" style="background-color: #872F35; border: none; border-radius: 10px;" OnClick="btnShowAddArticle_Click" />
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success py-2 mb-3">
        <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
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

    <asp:Panel ID="pnlArticleForm" runat="server" Visible="false" CssClass="admin-card mt-4 border-2" style="border-color: #D1B073;">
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

        <div class="text-end mt-4">
            <asp:Button ID="btnCancelArticle" runat="server" Text="Hủy bỏ" CssClass="btn btn-outline-secondary px-3 me-2" OnClick="btnCancelArticle_Click" />
            <asp:Button ID="btnSaveArticle" runat="server" Text="LƯU BÀI VIẾT" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none;" OnClick="btnSaveArticle_Click" />
        </div>
    </asp:Panel>

    <script>
        // @ts-nocheck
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
    </script>
</asp:Content>