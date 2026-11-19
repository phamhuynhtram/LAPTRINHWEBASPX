<%@ Page Title="Kiểm Duyệt Góc Trò Chuyện" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageGardenTalk.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageGardenTalk" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="fw-bold mb-1" style="color: #2A1B14;">Kiểm Duyệt Bài Viết Cộng Đồng (Garden Talk)</h4>
            <small class="text-muted">Duyệt hoặc ẩn các bài chia sẻ kỷ niệm tặng hoa của khách hàng</small>
        </div>
    </div>

    <div class="admin-card">
        <asp:GridView ID="gvPosts" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None" OnRowCommand="gvPosts_RowCommand">
            <Columns>
                <asp:BoundField DataField="MaBaiDang" HeaderText="ID" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold" />
                <asp:BoundField DataField="TenNguoiDang" HeaderText="Tác giả" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold" />
                <asp:BoundField DataField="TieuDe" HeaderText="Tiêu đề" HeaderStyle-CssClass="text-muted" />
                <asp:BoundField DataField="SoLuotThich" HeaderText="Lượt thích" HeaderStyle-CssClass="text-muted text-center" ItemStyle-CssClass="text-center" />
                <asp:TemplateField HeaderText="Trạng thái duyệt" HeaderStyle-CssClass="text-muted">
                    <ItemTemplate>
                        <span class='badge <%# Convert.ToBoolean(Eval("TrangThaiDuyet")) ? "bg-success" : "bg-warning" %>'>
                            <%# Convert.ToBoolean(Eval("TrangThaiDuyet")) ? "Đã duyệt" : "Chờ duyệt" %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Hành động" HeaderStyle-CssClass="text-muted text-end" ItemStyle-CssClass="text-end">
                    <ItemTemplate>
                        <asp:LinkButton ID="btnToggleApprove" runat="server" CommandName="ToggleApprove" CommandArgument='<%# Eval("MaBaiDang") %>' CssClass="btn btn-sm btn-outline-dark" style="border-radius: 6px; font-size: 11px;">
                            <%# Convert.ToBoolean(Eval("TrangThaiDuyet")) ? "Ẩn bài" : "Duyệt hiển thị" %>
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
