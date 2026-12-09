<%@ Page Title="Hoa Yêu Thích" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Wishlist.aspx.cs" Inherits="HuynhTramFlowers.Account.Wishlist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .wishlist-page-section {
            background-color: #FFFBF7;
            min-height: 75vh;
            padding-top: 28px;
            padding-bottom: 56px;
            display: flex;
            flex-direction: column;
        }
        .wishlist-page-section > .container {
            flex: 1;
            display: flex;
            flex-direction: column;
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
        .wishlist-empty-wrap {
            flex: 1;
            width: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 16px 0;
        }
        .wishlist-empty-box {
            background-color: #FFFFFF;
            border: 1px solid #EAE0D5;
            border-radius: 24px;
            padding: 56px 28px;
            text-align: center;
            width: 100%;
            max-width: 560px;
            margin: 0 auto;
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
    <section class="wishlist-page-section">
        <div class="container">
            <div class="row g-4" id="wishlistContainer"></div>

            <div id="pnlEmptyWishlistClient" class="wishlist-empty-wrap" style="display: none;">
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
            </div>
        </div>
    </section>

    <script type="application/json" id="flowersJsonData"><%= AllFlowersJson %></script>

    <script>
// @ts-nocheck
function getAllFlowersSafe() {
    try {
        var el = document.getElementById('flowersJsonData');
        if (!el || !el.textContent) return [];
        var parsed = JSON.parse(el.textContent);
        return Array.isArray(parsed) ? parsed : [];
    } catch (e) {
        return [];
    }
}

function removeWishlistItem(id) {
    var targetId = Number(id);
    if (!targetId) return;

    var formData = new URLSearchParams();
    formData.append('action', 'remove');
    formData.append('maBoHoa', targetId);

    fetch('<%= ResolveUrl("~/WishlistHandler.ashx") %>', {
        method: 'POST',
        credentials: 'same-origin',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8' },
        body: formData.toString()
    })
        .then(function (res) { return res.json(); })
        .then(function (data) {
            if (data && data.success) {
                var ids = data.ids || [];
                if (typeof applyWishlistState === 'function') {
                    applyWishlistState(ids);
                } else {
                    renderWishlistPage(ids);
                }
                if (typeof showToast === 'function') {
                    showToast('Đã bỏ khỏi danh sách yêu thích.');
                }
            }
        });
}

function formatVnd(amount) {
    return Number(amount || 0).toLocaleString('vi-VN') + ' đ';
}

function escapeHtml(str) {
    return String(str || '')
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;');
}

function renderWishlistPage(idsParam) {
    var container = document.getElementById('wishlistContainer');
    var emptyBox = document.getElementById('pnlEmptyWishlistClient');
    if (!container || !emptyBox) return;

    var allFlowers = getAllFlowersSafe();
    var ids = Array.isArray(idsParam) ? idsParam.map(Number) : (typeof serverWishlistIds !== 'undefined' ? serverWishlistIds : []);

    var matched = allFlowers.filter(function (f) {
        return ids.indexOf(Number(f.MaBoHoa)) !== -1;
    });

    if (matched.length === 0) {
        container.innerHTML = '';
        emptyBox.style.display = 'flex';
        return;
    }

    emptyBox.style.display = 'none';
    var html = '';
    matched.forEach(function (item) {
        var badgeHtml = item.Nhan ? '<span class="badge-tag-left">' + escapeHtml(item.Nhan) + '</span>' : '';
        html += '<div class="col-12 col-sm-6 col-md-4 col-xl-3">' +
            '<div class="flower-card h-100 d-flex flex-column">' +
            '<div class="flower-card-thumb position-relative">' +
            badgeHtml +
            '<button type="button" onclick="removeWishlistItem(' + Number(item.MaBoHoa) + ')" class="btn-remove-wishlist" title="Bỏ khỏi danh sách yêu thích">' +
            '<svg xmlns="http://www.w3.org/2000/svg" width="15" height="15" fill="currentColor" viewBox="0 0 16 16">' +
            '<path d="M4.646 4.646a.5.5 0 0 1 .708 0L8 7.293l2.646-2.647a.5.5 0 0 1 .708.708L8.707 8l2.647 2.646a.5.5 0 0 1-.708.708L8 8.707l-2.646 2.647a.5.5 0 0 1-.708-.708L7.293 8 4.646 5.354a.5.5 0 0 1 0-.708z"/>' +
            '</svg>' +
            '</button>' +
            '<a href="' + item.DetailUrl + '">' +
            '<img src="' + item.ImageUrl + '" alt="' + escapeHtml(item.TenBoHoa) + '" loading="lazy" />' +
            '</a>' +
            '</div>' +
            '<div class="flower-card-body d-flex flex-column flex-grow-1">' +
            '<h3 class="flower-card-title" style="font-size: 17px;">' +
            '<a href="' + item.DetailUrl + '">' + escapeHtml(item.TenBoHoa) + '</a>' +
            '</h3>' +
            '<div class="flower-card-price mb-2" style="font-size: 16px;">' +
            formatVnd(item.GiaHienTai) +
            '</div>' +
            '<div class="mt-auto pt-2">' +
            '<a href="' + item.DetailUrl + '" class="btn btn-sm btn-dark w-100 py-2 text-decoration-none" style="background-color: #872F35; border: none; border-radius: 10px; font-weight: 600; letter-spacing: 0.3px;">' +
            'Xem chi tiết &amp; Đặt hoa' +
            '</a>' +
            '</div>' +
            '</div>' +
            '</div>' +
            '</div>';
    });

    container.innerHTML = html;
}
</script>
</asp:Content>