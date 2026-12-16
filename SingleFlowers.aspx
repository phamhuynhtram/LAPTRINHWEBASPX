<%@ Page Title="Các Loài Hoa & Ý Nghĩa | HAUTE Flowers" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="SingleFlowers.aspx.cs" Inherits="HuynhTramFlowers.SingleFlowers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .single-flower-card {
            background: #FFFFFF;
            border: 1px solid #EDE5DD;
            border-radius: 18px;
            overflow: hidden;
            height: 100%;
            display: flex;
            flex-direction: column;
            transition: transform 0.25s ease, box-shadow 0.25s ease;
        }
        .single-flower-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 28px rgba(42, 27, 20, 0.07);
        }
        .single-flower-thumb {
            position: relative;
            width: 100%;
            height: 235px;
            overflow: hidden;
            background-color: #FAF6F0;
        }
        .single-flower-thumb img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.4s ease;
        }
        .single-flower-card:hover .single-flower-thumb img {
            transform: scale(1.04);
        }
        .single-flower-color-badge {
            position: absolute;
            top: 12px;
            left: 12px;
            background: rgba(255, 253, 249, 0.94);
            color: #7A3B3B;
            border: 1px solid #E5D4BE;
            font-size: 11.5px;
            font-weight: 600;
            padding: 4px 12px;
            border-radius: 20px;
        }
        .single-flower-body {
            padding: 20px 22px 22px;
            display: flex;
            flex-direction: column;
            flex-grow: 1;
        }
        .single-flower-title {
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 1.25rem;
            font-weight: 700;
            color: #2A1B14;
            margin-bottom: 2px;
        }
        .single-flower-sci {
            font-size: 12.5px;
            font-style: italic;
            color: #8F7F77;
            margin-bottom: 12px;
        }
        .single-flower-meaning {
            font-size: 13.5px;
            color: #4D3D37;
            line-height: 1.65;
            margin-bottom: 14px;
            flex-grow: 1;
        }
        .single-flower-care {
            font-size: 12.5px;
            color: #6E5A52;
            padding-top: 10px;
            border-top: 1px solid #F2EAE1;
        }
        .search-flower-bar {
            max-width: 500px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .search-flower-bar .form-control {
            border-radius: 10px !important;
            border: 1px solid #DFD2C3;
            background-color: #FFFDF9;
            padding: 10px 14px;
            font-size: 14px;
            color: #2A1B14;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }
        .search-flower-bar .form-control:focus {
            border: 1.5px solid #6E4E3D !important;
            background-color: #FFFFFF;
            box-shadow: 0 0 0 2.5px rgba(110, 78, 61, 0.12) !important;
            outline: none !important;
        }
        .btn-flower-search {
            background-color: #872F35;
            color: #FFFFFF;
            border: none;
            border-radius: 10px !important;
            padding: 10px 16px;
            font-size: 14px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            transition: background-color 0.2s ease, transform 0.15s ease;
        }
        .btn-flower-search:hover {
            background-color: #6E2328;
            color: #FFFFFF;
            transform: translateY(-1px);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5" style="background: linear-gradient(135deg, #FFFBF7 0%, #F5EAE1 100%); border-bottom: 1px solid #EFE8E1;">
        <div class="container text-center py-2">
            <span class="badge-botanical mb-2 d-inline-block">HAUTE BOTANICAL</span>
            <h1 class="serif-title mb-2" style="color: #7A3B3B; font-size: 36px;">Các Loài Hoa &amp; Ý Nghĩa</h1>
            <p class="mx-auto text-muted mb-4" style="max-width: 600px; font-size: 14.5px; line-height: 1.7;">
                Tìm hiểu tên gọi, sắc thái và thông điệp của từng loài hoa tươi được tuyển chọn tại HAUTE Flowers.
            </p>

            <asp:Panel ID="pnlSearchFlowers" runat="server" DefaultButton="btnSearchFlower" CssClass="search-flower-bar">
                <asp:TextBox ID="txtSearchKeyword" runat="server" CssClass="form-control" placeholder="Nhập tên loài hoa cần tìm..."></asp:TextBox>
                <asp:LinkButton ID="btnSearchFlower" runat="server" CssClass="btn-flower-search" ToolTip="Tìm kiếm" OnClick="btnSearchFlower_Click">
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" viewBox="0 0 16 16">
                        <path d="M11.742 10.344a6.5 6.5 0 1 0-1.397 1.398h-.001c.03.04.062.078.098.115l3.85 3.85a1 1 0 0 0 1.415-1.414l-3.85-3.85a1.007 1.007 0 0 0-.115-.1zM12 6.5a5.5 5.5 0 1 1-11 0 5.5 5.5 0 0 1 11 0z"/>
                    </svg>
                </asp:LinkButton>
                <asp:LinkButton ID="btnResetSearch" runat="server" Visible="false" CssClass="btn btn-outline-secondary px-3 py-2 text-nowrap" style="border-radius: 10px; font-size: 13.5px;" OnClick="btnResetSearch_Click">Tất cả</asp:LinkButton>
            </asp:Panel>
        </div>
    </section>

    <section class="py-5">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center mb-4 pb-2 border-bottom" style="border-color: #EFE8E1 !important;">
                <span style="font-size: 14px; color: #6E5A52;">
                    <asp:Literal ID="litResultSummary" runat="server"></asp:Literal>
                </span>
            </div>

            <div class="row g-4">
                <asp:Repeater ID="rptSingleFlowers" runat="server">
                    <ItemTemplate>
                        <div class="col-12 col-sm-6 col-lg-4">
                            <div class="single-flower-card">
                                <div class="single-flower-thumb">
                                    <img src='<%# ResolveUrl(Eval("HinhAnh") == DBNull.Value || string.IsNullOrEmpty(Eval("HinhAnh").ToString()) ? "~/Content/images/rose.jpg" : Eval("HinhAnh").ToString()) %>' alt='<%# Eval("TenLoaiHoa") %>' loading="lazy" />
                                    <%# !string.IsNullOrEmpty(Eval("MauSacChinh").ToString()) ? "<span class=\"single-flower-color-badge\">" + Eval("MauSacChinh") + "</span>" : "" %>
                                </div>
                                <div class="single-flower-body">
                                    <h3 class="single-flower-title"><%# Eval("TenLoaiHoa") %></h3>
                                    <div class="single-flower-sci">
                                        <%# Eval("TenKhoaHoc") != DBNull.Value && !string.IsNullOrEmpty(Eval("TenKhoaHoc").ToString()) ? Eval("TenKhoaHoc") : "Tuyển chọn HAUTE Atelier" %>
                                    </div>
                                    <div class="single-flower-meaning">
                                        <strong style="color: #7A3B3B;">Ý nghĩa:</strong> <%# Eval("YNghia") %>
                                    </div>
                                    <div class="single-flower-care">
                                        <strong style="color: #2A1B14;">Chăm sóc:</strong>
                                        <%# Eval("HuongDanBaoQuanRieng") != DBNull.Value && !string.IsNullOrEmpty(Eval("HuongDanBaoQuanRieng").ToString()) ? Eval("HuongDanBaoQuanRieng") : "Cắt chéo gốc 45 độ và thay nước sạch mỗi ngày." %>
                                    </div>
                                    <div class="mt-3 pt-2 text-end">
                                        <a href='<%# ResolveUrl("~/Flowers.aspx?flowerId=" + Eval("MaLoaiHoa")) %>' class="text-decoration-none fw-bold" style="font-size: 12.5px; color: #872F35;">
                                            Xem các bó có hoa này &rarr;
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <asp:Panel ID="pnlEmptyState" runat="server" Visible="false" CssClass="text-center py-5">
                <h5 class="serif-title" style="color: #7A3B3B;">Không tìm thấy hoa</h5>
                <p class="text-muted" style="font-size: 14px;">Không có loài hoa nào khớp với tên bạn vừa nhập.</p>
                <asp:Button ID="btnShowAllEmpty" runat="server" Text="Xem tất cả loài hoa" CssClass="btn btn-dark px-4 py-2" style="background-color: #872F35; border: none; border-radius: 10px;" OnClick="btnResetSearch_Click" />
            </asp:Panel>
        </div>
    </section>
</asp:Content>