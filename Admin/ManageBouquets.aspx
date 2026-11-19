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

    <!-- Table of Bouquets -->
    <div class="admin-card">
        <div class="table-responsive">
            <asp:GridView ID="gvBouquets" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None" OnRowCommand="gvBouquets_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaBoHoa" HeaderText="ID" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold" />
                    <asp:TemplateField HeaderText="Hình ảnh" HeaderStyle-CssClass="text-muted">
                        <ItemTemplate>
                            <img src='<%# ResolveUrl(Eval("HinhAnhChinh").ToString()) %>' alt="Hoa" style="width: 50px; height: 50px; object-fit: cover; border-radius: 8px;" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="TenBoHoa" HeaderText="Tên bó hoa" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold" />
                    <asp:BoundField DataField="TenDanhMuc" HeaderText="Danh mục" HeaderStyle-CssClass="text-muted" />
                    <asp:TemplateField HeaderText="Giá gốc" HeaderStyle-CssClass="text-muted">
                        <ItemTemplate>
                            <%# string.Format("{0:#,##0} đ", Eval("GiaGoc")) %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Giá khuyến mãi" HeaderStyle-CssClass="text-muted">
                        <ItemTemplate>
                            <%# Eval("GiaKhuyenMai") != null ? string.Format("{0:#,##0} đ", Eval("GiaKhuyenMai")) : "-" %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Nhan" HeaderText="Nhãn badge" HeaderStyle-CssClass="text-muted" />
                    <asp:BoundField DataField="SoLuotBan" HeaderText="Đã bán" HeaderStyle-CssClass="text-muted text-center" ItemStyle-CssClass="text-center" />
                    
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end" ItemStyle-CssClass="text-end">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditItem" CommandArgument='<%# Eval("MaBoHoa") %>' CssClass="btn btn-sm btn-outline-dark me-1" style="border-radius: 6px; font-size: 11px;">
                                ✏️ Sửa
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteItem" CommandArgument='<%# Eval("MaBoHoa") %>' CssClass="btn btn-sm btn-outline-danger" style="border-radius: 6px; font-size: 11px;" OnClientClick="return confirm('Bạn có chắc chắn muốn xóa mềm bó hoa này?');">
                                🗑️ Xóa
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <!-- Modal Thêm/Sửa Bó Hoa -->
    <asp:Panel ID="pnlEditForm" runat="server" Visible="false" CssClass="admin-card mt-4 border-2" style="border-color: #C9A961;">
        <h5 class="fw-bold mb-3" style="color: #7A3B3B;">
            <asp:Literal ID="litFormTitle" runat="server">Thêm Mới Bó Hoa</asp:Literal>
        </h5>
        <asp:HiddenField ID="hfEditId" runat="server" Value="0" />

        <div class="row g-3">
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Tên bó hoa *</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>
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

            <div class="col-12 col-md-3">
                <label class="form-label fw-bold" style="font-size: 13px;">Giá gốc (VNĐ) *</label>
                <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
            </div>
            <div class="col-12 col-md-3">
                <label class="form-label fw-bold" style="font-size: 13px;">Giá khuyến mãi (VNĐ)</label>
                <asp:TextBox ID="txtDiscountPrice" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
            </div>
            <div class="col-12 col-md-3">
                <label class="form-label fw-bold" style="font-size: 13px;">Kích thước</label>
                <asp:TextBox ID="txtDimensions" runat="server" CssClass="form-control" Text="Cao 50cm, Rộng 40cm"></asp:TextBox>
            </div>
            <div class="col-12 col-md-3">
                <label class="form-label fw-bold" style="font-size: 13px;">Đường dẫn ảnh chính</label>
                <asp:TextBox ID="txtImage" runat="server" CssClass="form-control" Text="/Content/images/rose.jpg"></asp:TextBox>
            </div>

            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Dịp tặng phù hợp</label>
                <asp:TextBox ID="txtOccasions" runat="server" CssClass="form-control" placeholder="Sinh nhật, Kỷ niệm, Khai trương..."></asp:TextBox>
            </div>
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Mô tả ngắn</label>
                <asp:TextBox ID="txtShortDesc" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Ý nghĩa thơ mộng (Garden of Poetry Story)</label>
                <asp:TextBox ID="txtPoeticMeaning" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Mô tả chi tiết tác phẩm hoa</label>
                <asp:TextBox ID="txtFullDesc" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Hướng dẫn bảo quản riêng</label>
                <asp:TextBox ID="txtCareGuide" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" Text="Cắt chéo cuống 45 độ, thay nước sạch mỗi ngày và để nơi thoáng gió."></asp:TextBox>
            </div>

            <!-- GÁN CÁC LOÀI HOA CẤU THÀNH (N-N) -->
            <div class="col-12">
                <div class="p-3 rounded-3" style="background-color: #FFFFF8; border: 1px solid #F0EBCE;">
                    <div class="fw-bold mb-2" style="color: #7A3B3B; font-size: 14px;">
                        🌸 Định Lượng Các Loài Hoa Cấu Thành Bó (Quan hệ N-N)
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
            <asp:Button ID="btnCancelEdit" runat="server" Text="Hủy bỏ" CssClass="btn btn-outline-secondary px-3 me-2" OnClick="btnCancelEdit_Click" />
            <asp:Button ID="btnSaveBouquet" runat="server" Text="LƯU BÓ HOA" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none;" OnClick="btnSaveBouquet_Click" />
        </div>
    </asp:Panel>
</asp:Content>
