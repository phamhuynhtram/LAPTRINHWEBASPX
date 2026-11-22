<%@ Page Title="Kiểm Duyệt Góc Trò Chuyện" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageGardenTalk.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageGardenTalk" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Kiểm Duyệt Bài Viết Cộng Đồng (Garden Talk)</h4>
            <small class="text-muted">Duyệt, ẩn hoặc xóa các bài chia sẻ kỷ niệm tặng hoa của khách hàng</small>
        </div>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success py-2 mb-3">
        <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
    </asp:Panel>

    <div class="admin-card">
        <div class="table-responsive">
            <asp:GridView ID="gvPosts" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None" OnRowCommand="gvPosts_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaBaiDang" HeaderText="ID" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:BoundField DataField="TenNguoiDang" HeaderText="Tác giả" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:BoundField DataField="TieuDe" HeaderText="Tiêu đề" HeaderStyle-CssClass="text-muted text-nowrap" />
                    <asp:BoundField DataField="SoLuotThich" HeaderText="Lượt thích" HeaderStyle-CssClass="text-muted text-center text-nowrap" ItemStyle-CssClass="text-center text-nowrap" />
                    <asp:TemplateField HeaderText="Trạng thái duyệt" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <span class='fw-bold <%# Convert.ToBoolean(Eval("TrangThaiDuyet")) ? "text-success" : "text-warning" %>'>
                                <%# Convert.ToBoolean(Eval("TrangThaiDuyet")) ? "Đã duyệt" : "Chờ duyệt" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end text-nowrap" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate>
                            <div class="d-inline-flex gap-1 align-items-center">
                                <asp:LinkButton ID="btnView" runat="server" CommandName="ViewPost" CommandArgument='<%# Eval("MaBaiDang") %>' CssClass="btn btn-sm btn-outline-secondary" style="border-radius: 6px; font-size: 11px; width: 62px;">
                                    Xem
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnToggleApprove" runat="server" CommandName="ToggleApprove" CommandArgument='<%# Eval("MaBaiDang") %>' CssClass="btn btn-sm btn-outline-dark" style="border-radius: 6px; font-size: 11px; width: 92px;">
                                    <%# Convert.ToBoolean(Eval("TrangThaiDuyet")) ? "Ẩn bài" : "Duyệt bài" %>
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeletePost" CommandArgument='<%# Eval("MaBaiDang") %>' CssClass="btn btn-sm btn-outline-danger" style="border-radius: 6px; font-size: 11px; width: 62px;" OnClientClick="return confirm('Bạn có chắc chắn muốn xóa bài viết cộng đồng này (bao gồm cả bình luận)?');">
                                    Xóa
                                </asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <asp:Panel ID="pnlPostDetail" runat="server" Visible="false" CssClass="admin-card mt-4 border-2" style="border-color: #D1B073;">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="fw-bold mb-0" style="color: #7A3B3B;">
                Chi Tiết Bài Viết #<asp:Literal ID="litDetailId" runat="server"></asp:Literal>
            </h5>
            <asp:Button ID="btnCloseDetail" runat="server" Text="Đóng" CssClass="btn btn-sm btn-outline-secondary" OnClick="btnCloseDetail_Click" />
        </div>

        <div class="row g-3">
            <div class="col-12 col-md-8">
                <div class="mb-2" style="font-size: 13.5px;">
                    <strong>Tác giả:</strong> <asp:Literal ID="litAuthor" runat="server"></asp:Literal>
                    <span class="mx-2 text-muted">|</span>
                    <strong>Ngày đăng:</strong> <asp:Literal ID="litCreatedDate" runat="server"></asp:Literal>
                </div>
                <h6 class="fw-bold text-dark mb-2">
                    <asp:Literal ID="litPostTitle" runat="server"></asp:Literal>
                </h6>
                <div class="p-3 bg-light rounded-3" style="font-size: 14px; white-space: pre-line;">
                    <asp:Literal ID="litPostContent" runat="server"></asp:Literal>
                </div>
            </div>
            <div class="col-12 col-md-4 text-center">
                <asp:Image ID="imgPostPhoto" runat="server" CssClass="img-fluid rounded-3 border" style="max-height: 240px; object-fit: cover;" />
            </div>
        </div>
    </asp:Panel>
</asp:Content>