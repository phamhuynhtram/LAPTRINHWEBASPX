/* ==========================================================================
   HUYNHTRAM FLOWERS - MAIN JAVASCRIPT
   Xử lý tương tác Luxury: Carousel, Wishlist, Giỏ hàng, Modal Đăng nhập, Chat widget, VietQR
   ========================================================================== */

document.addEventListener('DOMContentLoaded', function () {
    initWishlist();
    initChatWidget();
    initFilterTabs();
    initVoucherCopy();
});

// 1. WISHLIST MANAGEMENT (Lưu trữ và đồng bộ yêu thích)
function initWishlist() {
    let wishlist = JSON.parse(localStorage.getItem('ht_wishlist') || '[]');
    updateWishlistBadge(wishlist.length);

    document.querySelectorAll('.wishlist-heart-btn').forEach(btn => {
        let flowerId = btn.getAttribute('data-id');
        if (wishlist.includes(flowerId)) {
            btn.classList.add('active');
            btn.innerHTML = '♥';
        }

        btn.addEventListener('click', function (e) {
            e.preventDefault();
            e.stopPropagation();
            toggleWishlist(flowerId, btn);
        });
    });
}

function toggleWishlist(flowerId, btn) {
    let wishlist = JSON.parse(localStorage.getItem('ht_wishlist') || '[]');
    let idx = wishlist.indexOf(flowerId);

    if (idx === -1) {
        wishlist.push(flowerId);
        btn.classList.add('active');
        btn.innerHTML = '♥';
        showToast('Đã thêm bó hoa vào danh sách yêu thích!');
    } else {
        wishlist.splice(idx, 1);
        btn.classList.remove('active');
        btn.innerHTML = '♡';
        showToast('Đã xóa bó hoa khỏi danh sách yêu thích.');
    }

    localStorage.setItem('ht_wishlist', JSON.stringify(wishlist));
    updateWishlistBadge(wishlist.length);
}

function updateWishlistBadge(count) {
    let badge = document.getElementById('wishlistCountBadge');
    if (badge) {
        badge.innerText = count;
        badge.style.display = count > 0 ? 'flex' : 'none';
    }
}

// 2. PILL FILTER TABS (Lọc danh mục trang chủ tức thì)
function initFilterTabs() {
    const tabs = document.querySelectorAll('.pill-tab-btn');
    const cards = document.querySelectorAll('.flower-card-col');

    tabs.forEach(tab => {
        tab.addEventListener('click', function () {
            tabs.forEach(t => t.classList.remove('active'));
            this.classList.add('active');

            const filter = this.getAttribute('data-filter');
            cards.forEach(card => {
                const category = card.getAttribute('data-category');
                if (filter === 'all' || category === filter) {
                    card.style.display = 'block';
                    card.style.opacity = '0';
                    setTimeout(() => card.style.opacity = '1', 50);
                } else {
                    card.style.display = 'none';
                }
            });
        });
    });
}

// 3. TOAST NOTIFICATION
function showToast(message, isError = false) {
    let toast = document.getElementById('htToast');
    if (!toast) {
        toast = document.createElement('div');
        toast.id = 'htToast';
        toast.style.cssText = `
            position: fixed;
            bottom: 30px;
            left: 50%;
            transform: translateX(-50%);
            background-color: ${isError ? '#872F35' : '#2A1B14'};
            color: #FFFFFF;
            padding: 12px 24px;
            border-radius: 30px;
            font-size: 13.5px;
            font-weight: 500;
            box-shadow: 0 10px 30px rgba(0,0,0,0.25);
            z-index: 9999;
            opacity: 0;
            transition: opacity 0.3s ease;
            pointer-events: none;
            border: 1px solid #C9A961;
        `;
        document.body.appendChild(toast);
    }

    toast.innerText = message;
    toast.style.backgroundColor = isError ? '#872F35' : '#2A1B14';
    toast.style.opacity = '1';

    setTimeout(() => {
        toast.style.opacity = '0';
    }, 2800);
}

// 4. LIVE CHAT WIDGET
function initChatWidget() {
    const fab = document.getElementById('chatFabBtn');
    const box = document.getElementById('chatWidgetBox');
    const closeBtn = document.getElementById('chatCloseBtn');

    if (fab && box) {
        fab.addEventListener('click', function () {
            box.style.display = box.style.display === 'block' ? 'none' : 'block';
        });
    }

    if (closeBtn && box) {
        closeBtn.addEventListener('click', function () {
            box.style.display = 'none';
        });
    }
}

// 5. COPY VOUCHER CODE
function initVoucherCopy() {
    document.querySelectorAll('.btn-copy-voucher').forEach(btn => {
        btn.addEventListener('click', function () {
            const code = this.getAttribute('data-code');
            if (navigator.clipboard) {
                navigator.clipboard.writeText(code).then(() => {
                    showToast('Đã sao chép mã ưu đãi: ' + code);
                });
            } else {
                showToast('Mã ưu đãi: ' + code);
            }
        });
    });
}

// 6. VIETQR GENERATOR (Sinh ảnh mã QR thanh toán Napas tự động)
function generateVietQR(bankCode, accountNo, accountName, amount, orderCode) {
    // URL chuẩn VietQR API QuickLink
    // format: https://img.vietqr.io/image/<BANK_ID>-<ACCOUNT_NO>-compact2.jpg?amount=<AMOUNT>&addInfo=<DESCRIPTION>&accountName=<NAME>
    const safeName = encodeURIComponent(accountName);
    const safeInfo = encodeURIComponent(orderCode);
    return `https://img.vietqr.io/image/${bankCode}-${accountNo}-compact2.jpg?amount=${amount}&addInfo=${safeInfo}&accountName=${safeName}`;
}
