<%@ Page Title="Hoa Yêu Thích" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Wishlist.aspx.cs" Inherits="HuynhTramFlowers.Account.Wishlist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .wishlist-header-wrap {
            border-bottom: 1px solid #EFE7DE;
            padding-bottom: 20px;
            margin-bottom: 32px;
        }
        .btn-remove-wishlist {
            position: absolute;
            top: 12px;
            right: 12px;
            width: 34px;
            height: 34px;
            border-radius: 50%;
            background-color: rgba(255, 255, 255, 0.92);
            border: 1px solid #EAE0D5;
            color: #872F35;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
            z-index: 6;
            padding: 0;
        }
        .btn-remove-wishlist:hover {
            background-color: #872F35;
            color: #FFFFFF;
            border-color: #872F35;
            transform: scale(1.05);
        }
        .wishlist-empty-box {
            background-color: #FFFFFF;
            border: 1px solid #EAE0D5;
            border-radius: 24px;
            padding: 60px 24px;
            text-align: center;
            max-width: 560px;
            margin: 20px auto;
            box-shadow: 0 8px 28px rgba(42, 27, 20, 0.04);
        }
        .wishlist-empty-icon {
            width: 64px;
            height: 64px;
            border-radius: 50%;
            background-color: #FAF5F0;
            border: 1px solid #E5D5C3;
            color: #872F35;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 18px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:HiddenField ID="hfWishlistIds" runat="server" />
    <asp:Button ID="btnSyncWishlist" runat="server" OnClick="btnSyncWishlist_Click" Style="display:none;" />

    <section class="py-3" style="background-color: #FBF8F4; border-bottom: 1px solid #ECE5DE;">
        <div class="container">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-0" style="font-size: 13px;">
                    <li class="breadcrumb-item"><a href="<%= ResolveUrl("~/Default.aspx") %>">Trang chủ</a></li>
                    <li class="breadcrumb-item active">Hoa yêu thích</li>
                </ol>
            </nav>
        </div>
    </section>

    <section class="py-5" style="background-color: #FFFBF7; min-height: 65vh;">
        <div class="container">
            <div class="wishlist-header-wrap d-flex flex-wrap justify-content-between align-items-end gap-3">
                <div>
                    <span class="text-uppercase d-block mb-1" style="font-size: 11px; font-weight: 700; letter-spacing: 2px; color: #9C7228;">
                        SAVED BOUQUETS
                    </span>
                    <h2 class="serif-title mb-1" style="color: #2A1B14; font-size: 2rem;">Danh Sách Bó Hoa Yêu Thích</h2>
                    <p class="text-muted mb-0" style="font-size: 13.5px;">Những đóa hoa bạn đã lưu lại để trao tặng trong những dịp đặc biệt</p>
                </div>

                <a href="<%= ResolveUrl("~/Flowers.aspx") %>" class="btn btn-outline-dark px-3 py-2" style="border-radius: 12px; font-size: 13px; font-weight: 600; border-color: #D8CEC4; color: #4D3D37;">
                    Khám phá thêm bộ sưu tập →
                </a>
            </div>

            <div class="row g-4" id="wishlistContainer">
                <asp:Repeater ID="rptWishlist" runat="server" OnItemCommand="rptWishlist_ItemCommand">
                    <ItemTemplate>
                        <div class="col-12 col-sm-6 col-md-4 col-xl-3">
                            <div class="flower-card h-100 d-flex flex-column">
                                <div class="flower-card-thumb position-relative">
                                    <%# !string.IsNullOrEmpty(Convert.ToString(Eval("Nhan"))) ? "<span class='badge-tag-left'>" + Eval("Nhan") + "</span>" : "" %>
                                    
                                    <asp:LinkButton ID="btnRemove" runat="server" CommandName="Remove" CommandArgument='<%# Eval("MaBoHoa") %>'
                                        OnClientClick='<%# "removeLocalWishlist(" + Eval("MaBoHoa") + ");" %>'
                                        CssClass="btn-remove-wishlist" ToolTip="Bỏ khỏi danh sách yêu thích">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="15" height="15" fill="currentColor" viewBox="0 0 16 16">
                                            <path d="M4.646 4.646a.5.5 0 0 1 .708 0L8 7.293l2.646-2.647a.5.5 0 0 1 .708.708L8.707 8l2.647 2.646a.5.5 0 0 1-.708.708L8 8.707l-2.646 2.647a.5.5 0 0 1-.708-.708L7.293 8 4.646 5.354a.5.5 0 0 1 0-.708z"/>
                                        </svg>
                                    </asp:LinkButton>

                                    <a href='<%# ResolveUrl("~/FlowerDetail.aspx?id=" + Eval("MaBoHoa")) %>'>
                                        <img src='<%# ResolveUrl(Eval("HinhAnhChinh").ToString()) %>' alt='<%# Eval("TenBoHoa") %>' loading="lazy" />
                                    </a>
                                </div>

                                <div class="flower-card-body d-flex flex-column flex-grow-1">
                                    <h3 class="flower-card-title" style="font-size: 17px;">
                                        <a href='<%# ResolveUrl("~/FlowerDetail.aspx?id=" + Eval("MaBoHoa")) %>'><%# Eval("TenBoHoa") %></a>
                                    </h3>
                                    <div class="flower-card-price mb-2" style="font-size: 16px;">
                                        <%# string.Format("{0:#,##0} đ", Eval("GiaHienTai")) %>
                                    </div>
                                    <div class="mt-auto pt-2">
                                        <a href='<%# ResolveUrl("~/FlowerDetail.aspx?id=" + Eval("MaBoHoa")) %>' class="btn btn-sm btn-dark w-100 py-2 text-decoration-none" style="background-color: #872F35; border: none; border-radius: 10px; font-weight: 600; letter-spacing: 0.3px;">
                                            Xem chi tiết &amp; Đặt hoa
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <asp:Panel ID="pnlEmptyWishlist" runat="server" Visible="true">
                <div class="wishlist-empty-box">
                    <div class="wishlist-empty-icon">
                        <svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" fill="currentColor" viewBox="0 0 16 16">
                            <path d="m8 2.748-.717-.737C5.6.281 2.514.878 1.4 3.053c-.523 1.023-.641 2.5.314 4.385.92 1.815 2.834 3.989 6.286 6.357 3.452-2.368 5.365-4.542 6.286-6.357.955-1.886.838-3.362.314-4.385C13.486.878 10.4.28 8.717 2.01L8 2.748zM8 15C-7.333 4.868 3.279-3.04 7.824 1.143c.06.055.119.112.176.171a3.12 3.12 0 0 1 .176-.17C12.72-3.042 23.333 4.867 8 15z"/>
                        </svg>
                    </div>
                    <h4 class="serif-title mb-2" style="color: #2A1B14; font-size: 22px;">Chưa Có Bó Hoa Nào Được Lưu</h4>
                    <p class="text-muted mb-4" style="font-size: 14px; line-height: 1.7;">
                        Hãy nhấn vào biểu tượng trái tim trên mỗi tác phẩm hoa để lưu lại những thiết kế bạn yêu thích nhất cho những dịp đặc biệt.
                    </p>
                    <a href="<%= ResolveUrl("~/Flowers.aspx") %>" class="btn btn-dark px-4 py-2 text-decoration-none" style="background-color: #872F35; border: none; border-radius: 12px; font-weight: 600;">
                        Khám Phá Bộ Sưu Tập Hoa
                    </a>
                </div>
            </asp:Panel>
        </div>
    </section>

    <script>
// @ts-nocheck
        var wishlistKey = 'huynhtram_wishlist_<%= Session["UserId"] ?? "guest" %>';

        function extractIdsFromStorage() {
            var allIds = [];
            var keysToCheck = [wishlistKey, 'huynhtram_wishlist', 'wishlist', 'likedFlowers', 'favoriteFlowers'];

            for (var i = 0; i < localStorage.length; i++) {
                var k = localStorage.key(i);
                if (k && (k.toLowerCase().indexOf('wish') !== -1 || k.toLowerCase().indexOf('fav') !== -1 || k.toLowerCase().indexOf('heart') !== -1)) {
                    if (keysToCheck.indexOf(k) === -1) {
                        keysToCheck.push(k);
                    }
                }
            }

            keysToCheck.forEach(function (k) {
                var raw = localStorage.getItem(k);
                if (!raw) return;
                try {
                    var parsed = JSON.parse(raw);
                    if (Array.isArray(parsed)) {
                        parsed.forEach(function (item) {
                            var id = typeof item === 'object' && item !== null
                                ? Number(item.id || item.Id || item.maBoHoa || item.MaBoHoa)
                                : Number(item);
                            if (id > 0 && allIds.indexOf(id) === -1) {
                                allIds.push(id);
                            }
                        });
                    }
                } catch (e) { }
            });

            return allIds;
        }

        function removeLocalWishlist(id) {
            var targetId = Number(id);
            for (var i = 0; i < localStorage.length; i++) {
                var k = localStorage.key(i);
                if (!k) continue;
                if (k === wishlistKey || k.toLowerCase().indexOf('wish') !== -1 || k.toLowerCase().indexOf('fav') !== -1) {
                    var raw = localStorage.getItem(k);
                    if (!raw) continue;
                    try {
                        var arr = JSON.parse(raw);
                        if (Array.isArray(arr)) {
                            arr = arr.filter(function (item) {
                                var itemId = typeof item === 'object' && item !== null
                                    ? Number(item.id || item.Id || item.maBoHoa || item.MaBoHoa)
                                    : Number(item);
                                return itemId !== targetId;
                            });
                            localStorage.setItem(k, JSON.stringify(arr));
                        }
                    } catch (e) { }
                }
            }
        }

        window.addEventListener('DOMContentLoaded', function () {
            var isPostBack = '<%= IsPostBack %>' === 'True';
            if (!isPostBack) {
                var ids = extractIdsFromStorage();
                if (ids.length > 0) {
                    document.getElementById('<%= hfWishlistIds.ClientID %>').value = ids.join(',');
                    document.getElementById('<%= btnSyncWishlist.ClientID %>').click();
                }
            }
        });
    </script>
</asp:Content>