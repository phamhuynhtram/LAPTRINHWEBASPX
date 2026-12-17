<%@ Page Title="Lịch Sử Đơn Hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Orders.aspx.cs" Inherits="HuynhTramFlowers.Account.Orders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .order-card {
            background-color: #FFFFFF;
            border-radius: 20px;
            padding: 26px;
            box-shadow: 0 6px 20px rgba(42, 27, 20, 0.04);
            border: 1px solid #EAE0D5;
            margin-bottom: 22px;
            transition: border-color 0.25s ease, box-shadow 0.25s ease;
        }
        .order-card:hover {
            border-color: #C9A961;
            box-shadow: 0 10px 26px rgba(42, 27, 20, 0.07);
        }
        .order-card-clickable {
            cursor: pointer;
        }
        .order-item-row {
            border-bottom: 1px dashed #F0E8DF;
        }
        .order-item-row:last-child {
            border-bottom: none;
        }

        .haute-order-alert {
            background: linear-gradient(180deg, #FFFDF9 0%, #FAF3E8 100%);
            border: 1px solid #C9A961;
            border-radius: 14px;
            padding: 14px 20px;
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 8px 24px rgba(42, 27, 20, 0.06);
            color: #2A1B14;
            font-size: 14px;
            font-weight: 500;
        }
        .haute-order-alert-left {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .haute-order-alert-icon {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background-color: #F9F2E7;
            border: 1px solid #C9A961;
            color: #872F35;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .haute-order-alert-icon .icon-error {
            display: none;
        }
        .haute-msg-error .haute-order-alert {
            background: linear-gradient(180deg, #FFFDFB 0%, #FDF1F0 100%);
            border-color: #D98A8A;
            color: #7A1F20;
        }
        .haute-msg-error .haute-order-alert-icon {
            background-color: #FDF1F0;
            border-color: #D98A8A;
            color: #9E2A2B;
        }
        .haute-msg-error .haute-order-alert-icon .icon-success {
            display: none;
        }
        .haute-msg-error .haute-order-alert-icon .icon-error {
            display: block;
        }
        .haute-order-alert-close {
            border: none;
            background: transparent;
            color: #7A6A63;
            font-size: 20px;
            line-height: 1;
            cursor: pointer;
            padding: 0 4px;
        }
        .haute-order-alert-close:hover {
            color: #872F35;
        }

        .order-tracker-box {
            background-color: #FAF6F0;
            border: 1px solid #EAE0D5;
            border-radius: 16px;
            padding: 22px 24px;
            margin-bottom: 18px;
        }
        .order-tracker-box.is-cancelled-tracker {
            background: transparent;
            border: none;
            padding: 0;
        }
        .haute-cancelled-banner {
            background: #FCF7F6;
            border: 1px solid #EBD8D6;
            border-radius: 12px;
            padding: 12px 16px;
            display: flex;
            align-items: center;
            gap: 12px;
            text-align: left;
        }
        .haute-cancelled-icon {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background-color: #FFFFFF;
            border: 1px solid #E2C5C7;
            color: #872F35;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .haute-cancelled-title {
            color: #872F35;
            font-weight: 600;
            font-size: 13.5px;
            line-height: 1.4;
        }
        .haute-cancelled-reason {
            color: #4A3831;
            font-size: 13px;
            line-height: 1.5;
            margin-top: 2px;
        }
        .haute-cancelled-reason strong {
            color: #6E4E3D;
            font-weight: 500;
        }
        .order-status-pill {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 3px 10px;
            border-radius: 4px;
            font-size: 11.5px;
            font-weight: 600;
            letter-spacing: 0.3px;
            border: 1px solid transparent;
            line-height: 1.35;
            white-space: nowrap;
        }
        .tracker-steps {
            display: flex;
            justify-content: space-between;
            position: relative;
            max-width: 720px;
            margin: 0 auto;
        }
        .tracker-steps::before {
            content: '';
            position: absolute;
            top: 18px;
            left: 10%;
            right: 10%;
            height: 2px;
            background-color: #E2D9CE;
            z-index: 1;
        }
        .tracker-step {
            position: relative;
            z-index: 2;
            text-align: center;
            width: 25%;
        }
        .tracker-circle {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background-color: #E2D9CE;
            color: #FFFFFF;
            font-size: 13px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 8px;
            transition: all 0.25s ease;
        }
        .tracker-label {
            font-size: 12.5px;
            font-weight: 500;
            color: #9A8D84;
        }
        .tracker-step.completed .tracker-circle {
            background-color: #872F35;
            color: #FFFFFF;
        }
        .tracker-step.completed .tracker-label {
            color: #5E4D48;
            font-weight: 600;
        }
        .tracker-step.current .tracker-circle {
            background-color: #872F35;
            color: #FFFFFF;
            box-shadow: 0 0 0 5px rgba(135, 47, 53, 0.18);
        }
        .tracker-step.current .tracker-label {
            color: #872F35;
            font-weight: 700;
        }
        .haute-confirm-backdrop {
            position: fixed;
            inset: 0;
            background: rgba(34, 21, 16, 0.42);
            backdrop-filter: blur(2px);
            z-index: 10050;
            display: none;
            align-items: center;
            justify-content: center;
            padding: 20px;
            animation: hauteConfirmFadeIn 0.22s ease forwards;
        }
        .haute-confirm-card {
            position: relative;
            width: 100%;
            max-width: 420px;
            background: linear-gradient(180deg, #FFFDF9 0%, #FAF5EE 100%);
            border: 1px solid #D8C092;
            border-radius: 20px;
            padding: 34px 30px 28px;
            text-align: center;
            box-shadow: 0 20px 50px rgba(34, 21, 16, 0.2);
            animation: hauteConfirmPopUp 0.26s cubic-bezier(0.16, 1, 0.3, 1) forwards;
        }
        .haute-confirm-close {
            position: absolute;
            top: 14px;
            right: 16px;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            border: 1px solid #E8DDD0;
            background: #FFFFFF;
            color: #6E5A52;
            font-size: 18px;
            line-height: 1;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .haute-confirm-close:hover {
            background: #872F35;
            border-color: #872F35;
            color: #FFFFFF;
        }
        .haute-confirm-icon {
            width: 58px;
            height: 58px;
            margin: 0 auto 14px;
            border-radius: 50%;
            background: #F9F2E7;
            border: 1px solid #C9A961;
            color: #872F35;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .haute-confirm-eyebrow {
            font-size: 10.5px;
            font-weight: 700;
            letter-spacing: 2.2px;
            text-transform: uppercase;
            color: #9C7228;
            margin-bottom: 6px;
        }
        .haute-confirm-title {
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 1.45rem;
            font-weight: 700;
            color: #4A2E2B;
            margin-bottom: 10px;
        }
        .haute-confirm-divider {
            width: 48px;
            height: 1px;
            background: #D1B073;
            margin: 0 auto 14px;
        }
        .haute-confirm-msg {
            font-size: 14px;
            color: #5E4D48;
            line-height: 1.65;
            margin-bottom: 24px;
        }
        .haute-confirm-actions {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }
        .haute-confirm-cancel {
            min-width: 118px;
            padding: 10px 22px;
            border-radius: 12px;
            border: 1px solid #DFD2C2;
            background-color: #FAF6F0;
            color: #4A2E2B;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 0.6px;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .haute-confirm-cancel:hover {
            background-color: #F0E6D8;
            border-color: #C9A961;
            color: #2A1B14;
        }
        .haute-confirm-ok {
            min-width: 132px;
            padding: 10px 24px;
            border-radius: 12px;
            border: none;
            background-color: #872F35;
            color: #FFFFFF;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 0.8px;
            text-transform: uppercase;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: 0 6px 16px rgba(135, 47, 53, 0.25);
        }
        .haute-confirm-ok:hover {
            background-color: #6E2328;
            transform: translateY(-1px);
        }
        @keyframes hauteConfirmFadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        @keyframes hauteConfirmPopUp {
            from { opacity: 0; transform: translateY(14px) scale(0.96); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5" style="background-color: #FFFBF7;">
        <div class="container">
            <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
                <div>
                    <h2 class="serif-title mb-1" style="color: #2A1B14;">Lịch Sử Đơn Hàng Của Bạn</h2>
                    <p class="text-muted mb-0" style="font-size: 13.5px;">Bấm vào từng đơn hàng để theo dõi tiến trình cắm hoa và hành trình giao nhận</p>
                </div>
                <a href="<%= ResolveUrl("~/Flowers.aspx") %>" class="btn btn-dark px-4 py-2 text-nowrap" style="background-color: #872F35; border: none; border-radius: 12px; font-size: 13px; font-weight: 600;">
                    Đặt thêm hoa tươi
                </a>
            </div>

            <asp:Panel ID="pnlOrderAlert" runat="server" Visible="false">
                <div id="hauteOrderAlert" class="haute-order-alert">
                    <div class="haute-order-alert-left">
                        <span class="haute-order-alert-icon">
                            <svg class="icon-success" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                                <polyline points="20 6 9 17 4 12" />
                            </svg>
                            <svg class="icon-error" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="12" cy="12" r="10" /><line x1="12" y1="8" x2="12" y2="12" /><line x1="12" y1="16" x2="12.01" y2="16" />
                            </svg>
                        </span>
                        <span><asp:Literal ID="litOrderAlert" runat="server"></asp:Literal></span>
                    </div>
                    <button type="button" class="haute-order-alert-close" aria-label="Đóng" onclick="document.getElementById('hauteOrderAlert').style.display='none';">&times;</button>
                </div>
            </asp:Panel>

            <asp:Repeater ID="rptOrders" runat="server" OnItemCommand="rptOrders_ItemCommand">
                <ItemTemplate>
                    <div class="order-card">
                        <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 pb-3 border-bottom mb-3 order-card-clickable"
                            style="border-color: #EFE7DE !important;"
                            onclick="toggleOrderTracker('tracker_<%# Eval("MaDonHang") %>')">
                            <div>
                                <span class="fw-bold" style="font-size: 16px; color: #872F35;"><%# Eval("MaDonHangCode") %></span>
                                <span class="text-muted ms-2" style="font-size: 12.5px;">Đặt ngày: <%# Convert.ToDateTime(Eval("NgayTao")).ToString("dd/MM/yyyy HH:mm") %></span>
                                <span class="ms-2 text-muted" style="font-size: 11.5px; text-decoration: underline;">(Xem tiến trình)</span>
                            </div>
                            <div class="d-flex align-items-center gap-3" onclick="event.stopPropagation();">
                                <span class="order-status-pill" style='<%# GetStatusTextStyle(Eval("TenTrangThaiTiengViet")) %>'>
                                    <%# Eval("TenTrangThaiTiengViet") %>
                                </span>
                                <asp:LinkButton ID="lnkCancelOrder" runat="server"
                                    CommandName="CancelOrder"
                                    CommandArgument='<%# Eval("MaDonHang") %>'
                                    Visible='<%# IsCancellable(Eval("TenTrangThaiTiengViet")) %>'
                                    data-confirm-title="Xác Nhận Hủy Đơn"
                                    data-confirm-msg="Bạn có chắc chắn muốn hủy đơn hàng này không?"
                                    OnClientClick="return openOrderCancelConfirm(this);"
                                    CssClass="btn btn-sm btn-outline-danger px-3 py-1"
                                    style="border-radius: 8px; font-size: 12px;">
                                    Hủy đơn hàng
                                </asp:LinkButton>
                            </div>
                        </div>

                        <div id='tracker_<%# Eval("MaDonHang") %>' class='<%# Eval("TrangThaiDonHang").ToString() == "DA_HUY" ? "order-tracker-box is-cancelled-tracker" : "order-tracker-box" %>' style='<%# (Container.ItemIndex == 0 || Convert.ToInt32(Eval("MaDonHang")) == LastCancelledOrderId) ? "display: block;" : "display: none;" %>'>
                            <%# RenderOrderTrackerHtml(Eval("TenTrangThaiTiengViet"), Eval("LyDoHuy")) %>
                        </div>

                        <div class="mb-3 order-card-clickable" onclick="toggleOrderTracker('tracker_<%# Eval("MaDonHang") %>')">
                            <asp:Repeater ID="rptItems" runat="server" DataSource='<%# Eval("ChiTiet") %>'>
                                <ItemTemplate>
                                    <div class="d-flex align-items-center justify-content-between py-2 order-item-row">
                                        <div class="d-flex align-items-center gap-3">
                                            <img src='<%# ResolveUrl(Eval("HinhAnh") != null && !string.IsNullOrEmpty(Eval("HinhAnh").ToString()) ? Eval("HinhAnh").ToString() : "~/Content/images/rose.jpg") %>'
                                                alt="Hoa" style="width: 56px; height: 56px; object-fit: cover; border-radius: 10px; border: 1px solid #EAE0D5;" />
                                            <div>
                                                <div class="fw-bold" style="font-size: 14px; color: #2A1B14;"><%# Eval("TenBoHoa") %></div>
                                                <small class="text-muted">Số lượng: <%# Eval("SoLuong") %> x <%# string.Format("{0:#,##0} đ", Eval("DonGia")) %></small>
                                                <%# Eval("LoiNhanThiep") != null && !string.IsNullOrEmpty(Eval("LoiNhanThiep").ToString())
                                                    ? "<div class='small text-muted fst-italic mt-1'>Lời thiệp: \"" + Server.HtmlEncode(Eval("LoiNhanThiep").ToString()) + "\"</div>"
                                                    : "" %>
                                            </div>
                                        </div>
                                        <div class="fw-bold text-nowrap ms-3" style="color: #2A1B14; font-size: 14px;">
                                            <%# string.Format("{0:#,##0} đ", Eval("ThanhTien")) %>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>

                        <div class="d-flex flex-wrap justify-content-between align-items-end gap-3 pt-3 border-top" style="font-size: 13px; border-color: #EFE7DE !important;">
                            <div class="text-muted" style="line-height: 1.7;">
                                <div>
                                    <strong style="color: #2A1B14;">Người nhận:</strong> <%# Eval("HoTenNguoiNhan") %> - <%# Eval("SoDienThoaiNguoiNhan") %> — <%# (Eval("DiaChiGiaoHang") ?? "").ToString().Replace("))", ")").Replace(" (", " - ").TrimEnd(')') %>
                                </div>
                                <div>
                                    <strong style="color: #2A1B14;">Lịch giao dự kiến:</strong> <%# Convert.ToDateTime(Eval("NgayGiaoHang")).ToString("dd/MM/yyyy") %> <span class="mx-1">|</span> <%# Eval("GioGiaoHang") %>
                                </div>
                                <%# Eval("LoiNhanThiep") != null && !string.IsNullOrWhiteSpace(Eval("LoiNhanThiep").ToString())
                                    ? "<div class='mt-1'><strong style='color: #9C7228;'>Lời nhắn thiệp:</strong> <em>\"" + Server.HtmlEncode(Eval("LoiNhanThiep").ToString()) + "\"</em></div>"
                                    : "" %>
                                <%# Eval("GhiChu") != null && !string.IsNullOrWhiteSpace(Eval("GhiChu").ToString())
                                    ? "<div class='mt-1'><strong style='color: #872F35;'>Ghi chú cho Florist:</strong> " + Server.HtmlEncode(Eval("GhiChu").ToString()) + "</div>"
                                    : "" %>
                            </div>
                            <div class="text-end text-nowrap">
                                <span class="text-muted">Tổng thanh toán:</span>
                                <span class="fw-bold fs-5 ms-2" style="color: #872F35;">
                                    <%# string.Format("{0:#,##0} đ", Eval("TongThanhToan")) %>
                                </span>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlNoOrders" runat="server" Visible="false" CssClass="text-center py-5">
                <h4 class="serif-title mt-3" style="color: #7A3B3B;">Bạn chưa có đơn hàng nào</h4>
                <p class="text-muted">Hãy chọn ngay một bó hoa rực rỡ để trao gửi yêu thương đến người thân yêu bạn nhé!</p>
                <a href="<%= ResolveUrl("~/Flowers.aspx") %>" class="btn btn-dark px-4 py-2 mt-2" style="background-color: #872F35; border: none; border-radius: 12px; font-size: 13px;">
                    Khám phá bộ sưu tập hoa
                </a>
            </asp:Panel>
        </div>
    </section>

    <div id="hauteOrderConfirmBackdrop" class="haute-confirm-backdrop" onclick="if(event.target === this) closeOrderCancelConfirm();">
        <div class="haute-confirm-card">
            <button type="button" class="haute-confirm-close" aria-label="Đóng" onclick="closeOrderCancelConfirm()">&times;</button>
            <div class="haute-confirm-icon">
                <svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="10" /><line x1="12" y1="8" x2="12" y2="12" /><line x1="12" y1="16" x2="12.01" y2="16" />
                </svg>
            </div>
            <div class="haute-confirm-eyebrow">HAUTE ATELIER</div>
            <div id="hauteOrderConfirmTitle" class="haute-confirm-title">Xác Nhận Hủy Đơn</div>
            <div class="haute-confirm-divider"></div>
            <div id="hauteOrderConfirmMsg" class="haute-confirm-msg">Bạn có chắc chắn muốn hủy đơn hàng này không?</div>
            <div class="haute-confirm-actions">
                <button type="button" class="haute-confirm-cancel" onclick="closeOrderCancelConfirm()">Hủy</button>
                <button type="button" class="haute-confirm-ok" onclick="proceedOrderCancelConfirm()">Xác nhận</button>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        //@ts-nocheck
var _pendingCancelOrderBtn = null;

function toggleOrderTracker(trackerId) {
    var el = document.getElementById(trackerId);
    if (!el) return;
    el.style.display = (el.style.display === 'none' || el.style.display === '') ? 'block' : 'none';
}

function openOrderCancelConfirm(el) {
    if (!el) return true;
    if (el.getAttribute('data-haute-confirmed') === '1') {
        el.removeAttribute('data-haute-confirmed');
        return true;
    }
    _pendingCancelOrderBtn = el;
    var titleEl = document.getElementById('hauteOrderConfirmTitle');
    var msgEl = document.getElementById('hauteOrderConfirmMsg');
    var backdrop = document.getElementById('hauteOrderConfirmBackdrop');
    if (titleEl) titleEl.textContent = el.getAttribute('data-confirm-title') || 'Xác Nhận Hủy Đơn';
    if (msgEl) msgEl.textContent = el.getAttribute('data-confirm-msg') || 'Bạn có chắc chắn muốn hủy đơn hàng này không?';
    if (backdrop) backdrop.style.display = 'flex';
    return false;
}

function closeOrderCancelConfirm() {
    var backdrop = document.getElementById('hauteOrderConfirmBackdrop');
    if (backdrop) backdrop.style.display = 'none';
    _pendingCancelOrderBtn = null;
}

function proceedOrderCancelConfirm() {
    var target = _pendingCancelOrderBtn;
    closeOrderCancelConfirm();
    if (!target) return;
    target.setAttribute('data-haute-confirmed', '1');
    if (target.tagName === 'A') {
        var href = target.getAttribute('href') || '';
        var match = href.match(/__doPostBack\('([^']+)','([^']*)'\)/);
        if (match && typeof window.__doPostBack === 'function') {
            window.__doPostBack(match[1], match[2]);
            return;
        }
    }
    target.click();
}

document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') {
        closeOrderCancelConfirm();
    }
});

(function () {
    var modal = document.getElementById('hauteOrderConfirmBackdrop');
    if (modal && modal.parentNode !== document.body) {
        document.body.appendChild(modal);
    }
})();
</script>
</asp:Content>