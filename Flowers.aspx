<%@ Page Title="Bộ Sưu Tập Hoa Tươi" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Flowers.aspx.cs" Inherits="HuynhTramFlowers.Flowers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .filter-sidebar {
            background-color: #FFFFFF;
            border-radius: 20px;
            padding: 24px;
            border: 1px solid #ECE5DE;
            box-shadow: 0 4px 16px rgba(42, 27, 20, 0.03);
        }
        .filter-title {
            font-size: 14px;
            font-weight: 700;
            color: #2A1B14;
            letter-spacing: 1px;
            text-transform: uppercase;
            border-bottom: 2px solid #C9A961;
            padding-bottom: 8px;
            margin-bottom: 16px;
        }
        .sidebar-search-group {
            display: flex;
            align-items: center;
            gap: 6px;
        }
        .sidebar-search-group .form-control {
            border-radius: 10px !important;
            border: 1px solid #DFD2C3;
            background-color: #FFFDF9;
            font-size: 13.5px;
            padding: 8px 12px;
            color: #2A1B14;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }
        .sidebar-search-group .form-control:focus {
            border-color: #872F35;
            background-color: #FFFFFF;
            box-shadow: 0 0 0 3px rgba(135, 47, 53, 0.08);
        }
        .btn-sidebar-search {
            background-color: #872F35;
            color: #FFFFFF;
            border: none;
            border-radius: 10px !important;
            padding: 8px 14px;
            font-size: 13px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            transition: background-color 0.2s ease, transform 0.15s ease;
        }
        .btn-sidebar-search:hover {
            background-color: #6E2328;
            color: #FFFFFF;
            transform: translateY(-1px);
        }
        .filter-cat-link {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 8px 12px;
            border-radius: 8px;
            color: #5E4D48;
            font-size: 13.5px;
            transition: all 0.2s ease;
            text-decoration: none;
            margin-bottom: 4px;
        }
        .filter-cat-link:hover, .filter-cat-link.active {
            background-color: #FBEEE3;
            color: #872F35;
            font-weight: 600;
        }
        .filter-count {
            font-size: 11px;
            background-color: #F0EAE1;
            padding: 2px 8px;
            border-radius: 10px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-4" style="background-color: #F8F5F0; border-bottom: 1px solid #EAE3DC;">
        <div class="container">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-2" style="font-size: 13px;">
                    <li class="breadcrumb-item"><a href="<%= ResolveUrl("~/Default.aspx") %>">Trang chủ</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Bộ sưu tập hoa tươi</li>
                </ol>
            </nav>
            <h1 class="serif-title mb-1" style="font-size: 2.2rem; color: #2A1B14;">Bộ Sưu Tập Hoa Tươi HAUTE</h1>
            <p class="text-muted mb-0" style="font-size: 14px;">
                Tuyển chọn các tác phẩm hoa cắm tay và hoa nghệ thuật cao cấp tại TP. Cao Lãnh.
            </p>
        </div>
    </section>

    <section class="py-5">
        <div class="container">
            <div class="row g-4">
                <div class="col-12 col-lg-3">
                    <div class="filter-sidebar">
                        <div class="mb-4">
                            <div class="filter-title">Tìm kiếm</div>
                            <asp:Panel ID="pnlSidebarSearch" runat="server" DefaultButton="btnSearch" CssClass="sidebar-search-group">
                                <asp:TextBox ID="txtKeyword" runat="server" CssClass="form-control" placeholder="Tên hoa, dịp tặng..."></asp:TextBox>
                                <asp:LinkButton ID="btnSearch" runat="server" CssClass="btn-sidebar-search" ToolTip="Tìm kiếm" OnClick="btnFilter_Click">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="15" height="15" fill="currentColor" viewBox="0 0 16 16">
                                        <path d="M11.742 10.344a6.5 6.5 0 1 0-1.397 1.398h-.001c.03.04.062.078.098.115l3.85 3.85a1 1 0 0 0 1.415-1.414l-3.85-3.85a1.007 1.007 0 0 0-.115-.1zM12 6.5a5.5 5.5 0 1 1-11 0 5.5 5.5 0 0 1 11 0z"/>
                                    </svg>
                                </asp:LinkButton>
                            </asp:Panel>
                        </div>

                        <div class="mb-4">
                            <div class="filter-title">Danh mục dịp tặng</div>
                            <div>
                                <a href="<%= ResolveUrl("~/Flowers.aspx") %>" class='filter-cat-link <%= (SelectedCatId == 0) ? "active" : "" %>'>
                                    <span>Tất cả các dịp</span>
                                    <span class="filter-count"><%= TotalAllFlowers %></span>
                                </a>
                                <asp:Repeater ID="rptCategories" runat="server">
                                    <ItemTemplate>
                                        <a href='<%# ResolveUrl("~/Flowers.aspx?cat=" + Eval("MaDanhMuc")) %>' class='filter-cat-link <%# (SelectedCatId == Convert.ToInt32(Eval("MaDanhMuc"))) ? "active" : "" %>'>
                                            <span><%# Eval("TenDanhMuc") %></span>
                                            <span class="filter-count"><%# Eval("SoLuongBoHoa") %></span>
                                        </a>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>

                        <div class="mb-4">
                            <div class="filter-title">Khoảng giá</div>
                            <asp:RadioButtonList ID="rblPriceRange" runat="server" AutoPostBack="true" OnSelectedIndexChanged="rblPriceRange_SelectedIndexChanged" CssClass="d-flex flex-column gap-2" RepeatLayout="UnorderedList">
                                <asp:ListItem Text="Tất cả mức giá" Value="all" Selected="True"></asp:ListItem>
                                <asp:ListItem Text="Dưới 500.000 đ" Value="under_500"></asp:ListItem>
                                <asp:ListItem Text="500.000 đ - 1.000.000 đ" Value="500_1000"></asp:ListItem>
                                <asp:ListItem Text="1.000.000 đ - 2.000.000 đ" Value="1000_2000"></asp:ListItem>
                                <asp:ListItem Text="Trên 2.000.000 đ" Value="over_2000"></asp:ListItem>
                            </asp:RadioButtonList>
                        </div>

                        <div>
                            <a href="<%= ResolveUrl("~/Flowers.aspx") %>" class="btn btn-sm btn-outline-secondary w-100" style="border-radius: 12px;">
                                ↻ Đặt lại bộ lọc
                            </a>
                        </div>
                    </div>
                </div>

                <div class="col-12 col-lg-9">
                    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 p-3 bg-white rounded-3 border" style="border-color: #ECE5DE !important;">
                        <div style="font-size: 13.5px; color: #5E4D48;">
                            Tìm thấy <strong style="color: #872F35;"><asp:Literal ID="litResultCount" runat="server">0</asp:Literal></strong> tác phẩm hoa tươi
                        </div>
                        <div class="d-flex align-items-center gap-2">
                            <span style="font-size: 13px; color: #5E4D48;">Sắp xếp theo:</span>
                            <asp:DropDownList ID="ddlSort" runat="server" CssClass="form-select form-select-sm" AutoPostBack="true" OnSelectedIndexChanged="ddlSort_SelectedIndexChanged" style="width: 170px; border-radius: 10px;">
                                <asp:ListItem Text="Mới nhất" Value="moi_nhat"></asp:ListItem>
                                <asp:ListItem Text="Bán chạy nhất" Value="ban_chay"></asp:ListItem>
                                <asp:ListItem Text="Giá tăng dần" Value="gia_tang"></asp:ListItem>
                                <asp:ListItem Text="Giá giảm dần" Value="gia_giam"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <div class="row g-4">
                        <asp:Repeater ID="rptFlowers" runat="server">
                            <ItemTemplate>
                                <div class="col-12 col-sm-6 col-md-4">
                                    <div class="flower-card">
                                        <div class="flower-card-thumb">
                                            <span class="badge-tag-left"><%# Eval("Nhan") %></span>
                                            <span class="badge-tag-right">GIAO HỎA TỐC</span>
                                            
                                            <a href='<%# ResolveUrl("~/FlowerDetail.aspx?id=" + Eval("MaBoHoa")) %>'>
                                                <img src='<%# ResolveUrl(Eval("HinhAnhChinh").ToString()) %>' alt='<%# Eval("TenBoHoa") %>' loading="lazy" />
                                            </a>

                                            <button type="button" class="wishlist-heart-btn" data-id='<%# Eval("MaBoHoa") %>' title="Yêu thích">
                                                ♡
                                            </button>
                                        </div>

                                        <div class="flower-card-body">
                                            <div class="flower-card-header">
                                                <h3 class="flower-card-title">
                                                    <a href='<%# ResolveUrl("~/FlowerDetail.aspx?id=" + Eval("MaBoHoa")) %>'><%# Eval("TenBoHoa") %></a>
                                                </h3>
                                                <div class="flower-card-price">
                                                    <%# Convert.ToBoolean(Eval("CoGiamGia")) ? "<span class='flower-card-oldprice'>" + string.Format("{0:#,##0} đ", Eval("GiaGoc")) + "</span>" : "" %>
                                                    <%# string.Format("{0:#,##0} đ", Eval("GiaHienTai")) %>
                                                </div>
                                            </div>

                                            <p class="flower-card-desc">
                                                <%# Eval("MoTaNgan") %>
                                            </p>

                                            <div class="mt-auto">
                                                <button type="button" class="btn-reserve-order" onclick="onCardOrderClick(<%# Eval("MaBoHoa") %>, '<%# ResolveUrl("~/FlowerDetail.aspx?id=" + Eval("MaBoHoa")) %>')">
                                                    + ĐẶT HOA NGAY
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>

                        <asp:Panel ID="pnlNoResult" runat="server" Visible="false" CssClass="col-12 text-center py-5">
                            <h4 class="serif-title mt-3" style="color: #7A3B3B;">Không tìm thấy tác phẩm hoa phù hợp</h4>
                            <p class="text-muted">Quý khách vui lòng thử tìm kiếm với từ khóa khác hoặc điều chỉnh khoảng giá.</p>
                            <a href="<%= ResolveUrl("~/Flowers.aspx") %>" class="btn btn-outline-dark px-4 py-2 mt-2" style="border-radius: 20px;">
                                Xem tất cả hoa tươi
                            </a>
                        </asp:Panel>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <script>
        //@ts-nocheck
        function onCardOrderClick(flowerId, detailUrl) {
            var isLoggedIn = '<%= Session["User"] != null %>' === 'True';
            if (!isLoggedIn) {
                if (typeof promptLogin === 'function') {
                    promptLogin(detailUrl);
                } else {
                    window.location.href = '<%= ResolveUrl("~/Account/Login.aspx") %>?returnUrl=' + encodeURIComponent(detailUrl);
                }
            } else {
                window.location.href = detailUrl;
            }
        }

        (function () {
            var isLoggedIn = '<%= Session["User"] != null %>' === 'True';
            if (!isLoggedIn) {
                Object.keys(localStorage).forEach(function (key) {
                    if (key.toLowerCase().indexOf('wishlist') !== -1 || key.toLowerCase().indexOf('favorite') !== -1) {
                        localStorage.removeItem(key);
                    }
                });

                function resetUnauthHearts() {
                    document.querySelectorAll('.wishlist-heart-btn').forEach(function (btn) {
                        btn.classList.remove('active', 'liked', 'favorited', 'is-favorite');
                        btn.innerHTML = '♡';
                    });
                }

                resetUnauthHearts();
                document.addEventListener('DOMContentLoaded', resetUnauthHearts);
                window.addEventListener('load', resetUnauthHearts);

                document.addEventListener('click', function (e) {
                    var btn = e.target.closest('.wishlist-heart-btn');
                    if (btn) {
                        e.preventDefault();
                        e.stopImmediatePropagation();
                        resetUnauthHearts();
                        if (typeof promptLogin === 'function') {
                            promptLogin(window.location.href);
                        } else {
                            window.location.href = '<%= ResolveUrl("~/Account/Login.aspx") %>?returnUrl=' + encodeURIComponent(window.location.href);
                        }
                    }
                }, true);
    }
})();
</script>
</asp:Content>