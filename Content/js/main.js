// @ts-nocheck
document.addEventListener('DOMContentLoaded', function () {
    initChatWidget();
    initFilterTabs();
    initVoucherCopy();
});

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

function generateVietQR(bankCode, accountNo, accountName, amount, orderCode) {
    const safeName = encodeURIComponent(accountName);
    const safeInfo = encodeURIComponent(orderCode);
    return `https://img.vietqr.io/image/${bankCode}-${accountNo}-compact2.jpg?amount=${amount}&addInfo=${safeInfo}&accountName=${safeName}`;
}