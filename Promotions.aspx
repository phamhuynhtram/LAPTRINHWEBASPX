<%@ Page Title="Ưu Đãi & Tri Ân | HAUTE Flowers" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Promotions.aspx.cs" Inherits="HuynhTramFlowers.Promotions" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .voucher-card {
            background-color: #FFFFFF;
            border: 1px solid #EAE2D7;
            border-radius: 14px;
            padding: 24px;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }
        .voucher-card:hover {
            border-color: #C9A961;
            box-shadow: 0 8px 24px rgba(42, 27, 20, 0.05);
        }
        .voucher-code {
            font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
            font-size: 13.5px;
            font-weight: 700;
            letter-spacing: 1.5px;
            color: #2A1B14;
            background-color: #F7F2EB;
            padding: 5px 12px;
            border-radius: 6px;
        }
        .btn-copy-clean {
            background-color: #872F35;
            color: #FFFFFF;
            border: none;
            font-size: 12px;
            font-weight: 500;
            padding: 7px 16px;
            border-radius: 999px;
            transition: background-color 0.2s ease;
        }
        .btn-copy-clean:hover {
            background-color: #6E2328;
            color: #FFFFFF;
        }

        .member-card {
            background-color: #FFFFFF;
            border: 1px solid #EAE2D7;
            border-radius: 16px;
            padding: 28px 24px;
        }
        .member-card.is-gold {
            background-color: #FCF9F4;
            border-color: #DFCDAE;
        }
        .member-card.is-vip {
            background-color: #2A1B14;
            border-color: #2A1B14;
            color: #FFFDF9;
        }
        .member-tier-en {
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: #9A8270;
            display: block;
            margin-bottom: 6px;
        }
        .member-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .member-list li {
            position: relative;
            padding-left: 14px;
            font-size: 13.5px;
            line-height: 1.65;
            margin-bottom: 8px;
            color: #5C4B44;
        }
        .member-list li::before {
            content: "—";
            position: absolute;
            left: 0;
            color: #B89768;
        }
        .member-card.is-vip .member-list li {
            color: #E2D9D0;
        }
    </style>

    <section class="py-5" style="background: linear-gradient(135deg, #FFFBF7 0%, #F5EAE1 100%); border-bottom: 1px solid #EFE8E1;">
        <div class="container text-center py-4">
            <span class="badge-botanical mb-3 d-inline-block">HAUTE PRIVILEGE</span>
            <h1 class="serif-title mb-3" style="color: #7A3B3B; font-size: 38px;">Hương Sắc Tri Ân &amp; Mã Ưu Đãi Độc Quyền</h1>
            <p class="mx-auto text-muted" style="max-width: 650px; font-size: 15px; line-height: 1.8;">
                Mỗi nhành hoa là một tấm chân tình. HAUTE Flowers trân quý và gửi gắm những đặc quyền ngọt ngào nhất 
                dành riêng cho khách hàng thân thiết tại Cao Lãnh và toàn quốc.
            </p>
        </div>
    </section>

    <section class="py-5">
        <div class="container">
            <div class="p-4 p-md-5 rounded-4 shadow-sm" style="background-color: #2A1B14; color: #FFFBF7;">
                <div class="row align-items-center g-4">
                    <div class="col-lg-6">
                        <span class="badge bg-warning text-dark px-3 py-2 rounded-pill fw-bold mb-3" style="font-size: 13px;">GIỜ VÀNG HOA TƯƠI</span>
                        <h2 class="serif-title text-white mb-3" style="font-size: 32px;">Đóa Hồng Yêu Thương - Giảm Đến 30%</h2>
                        <p style="color: #D6CBC4; font-size: 14.5px; line-height: 1.7;" class="mb-4">
                            Cơ hội sở hữu những mẫu hoa nhập khẩu và thiết kế thủ công độc bản với mức giá ưu đãi nhất hôm nay. 
                            Số lượng hoa tươi trong ngày có giới hạn!
                        </p>
                        <div class="d-flex gap-3 text-center">
                            <div class="p-3 rounded-3" style="background: rgba(255,255,255,0.1); min-width: 70px;">
                                <span class="d-block fw-bold fs-3 text-warning" id="flashHours">08</span>
                                <small style="font-size: 11px; text-transform: uppercase;">Giờ</small>
                            </div>
                            <div class="p-3 rounded-3" style="background: rgba(255,255,255,0.1); min-width: 70px;">
                                <span class="d-block fw-bold fs-3 text-warning" id="flashMinutes">45</span>
                                <small style="font-size: 11px; text-transform: uppercase;">Phút</small>
                            </div>
                            <div class="p-3 rounded-3" style="background: rgba(255,255,255,0.1); min-width: 70px;">
                                <span class="d-block fw-bold fs-3 text-warning" id="flashSeconds">20</span>
                                <small style="font-size: 11px; text-transform: uppercase;">Giây</small>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6 text-center">
                        <div class="p-2 rounded-4" style="background: rgba(255,255,255,0.05); border: 1px dashed #D1B073;">
                            <img src='<%= ResolveUrl("~/Content/images/banner2.png") %>' alt="Flash Sale Flower" class="img-fluid rounded-4" style="max-height: 280px; object-fit: cover;" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="py-5" style="background-color: #FFFDF9;">
        <div class="container">
            <div class="text-center mb-5">
                <span class="badge-botanical mb-2">GIFT VOUCHER</span>
                <h2 class="serif-title" style="color: #7A3B3B;">Mã Giảm Giá</h2>
                <p class="text-muted" style="font-size: 14px;">Chạm nút "Sao chép" để áp dụng trực tiếp tại bước thanh toán</p>
            </div>

            <div class="row g-4">
                <asp:Repeater ID="rptVouchers" runat="server">
                    <ItemTemplate>
                        <div class="col-12 col-md-6 col-lg-4">
                            <div class="voucher-card h-100 d-flex flex-column justify-content-between">
                                <div>
                                    <div class="d-flex justify-content-between align-items-center mb-3">
                                        <span class="voucher-code"><%# Eval("Code") %></span>
                                        <span style="color: #872F35; font-weight: bold; font-size: 13px;">
                                            Còn <%# Eval("SoLuongConLai") %> lượt
                                        </span>
                                    </div>
                                    <h5 class="serif-title fw-bold mb-2" style="color: #2A1B14; font-size: 20px;">
                                        Giảm <%# Eval("PhanTramGiam") %>% <span class="fw-normal text-muted" style="font-size: 15px;">(tối đa <%# string.Format("{0:N0}&nbsp;đ", Eval("SoTienGiamToiDa")) %>)</span>
                                    </h5>
                                    <p class="text-muted mb-4" style="font-size: 13.5px; line-height: 1.6;">
                                        <%# Eval("MoTa") %>
                                    </p>
                                </div>

                                <div class="d-flex justify-content-between align-items-center pt-3 border-top" style="border-color: #EFE8DF !important; font-size: 12.5px; color: #6E5A52;">
                                    <div>
                                        <div>Đơn tối thiểu: <strong style="color: #2A1B14;"><%# string.Format("{0:N0}&nbsp;đ", Eval("DonHangToiThieu")) %></strong></div>
                                        <div>HSD: <strong style="color: #2A1B14;"><%# string.Format("{0:dd/MM/yyyy}", Eval("NgayKetThuc")) %></strong></div>
                                    </div>
                                    <button type="button" class="btn-copy-clean text-nowrap flex-shrink-0" onclick="copyVoucher('<%# Eval("Code") %>')">
                                        Sao chép
                                    </button>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <section class="py-5">
        <div class="container">
            <div class="text-center mb-5">
                <span class="badge-botanical mb-2">MEMBERSHIP TIERS</span>
                <h2 class="serif-title" style="color: #7A3B3B;">Hạng Thành Viên &amp; Đặc Quyền Tích Điểm</h2>
                <p class="text-muted mx-auto" style="max-width: 600px; font-size: 14px;">
                    Mỗi lần trao gửi hoa tươi là một dấu ấn tích lũy. Càng đồng hành nhiều cùng HAUTE, 
                    bạn càng nhận được nhiều ưu đãi.
                </p>
            </div>

            <div class="row g-4">
                <div class="col-12 col-md-6 col-lg-3">
                    <div class="member-card h-100">
                        <span class="member-tier-en">Petal</span>
                        <h4 class="serif-title fw-bold mb-1" style="color: #2A1B14; font-size: 21px;">Thành Viên Đồng</h4>
                        <div class="text-muted mb-3 pb-3 border-bottom" style="font-size: 13px; border-color: #EFE8DF !important;">
                            Chi tiêu: 0đ – 1.000.000đ
                        </div>
                        <ul class="member-list">
                            <li>Tích 1% điểm thưởng mỗi đơn</li>
                            <li>Tặng thiệp viết tay miễn phí</li>
                            <li>Cập nhật bộ sưu tập mới sớm</li>
                        </ul>
                    </div>
                </div>

                <div class="col-12 col-md-6 col-lg-3">
                    <div class="member-card h-100">
                        <span class="member-tier-en">Blossom</span>
                        <h4 class="serif-title fw-bold mb-1" style="color: #2A1B14; font-size: 21px;">Thành Viên Bạc</h4>
                        <div class="text-muted mb-3 pb-3 border-bottom" style="font-size: 13px; border-color: #EFE8DF !important;">
                            Chi tiêu: 1.000.000đ – 3.000.000đ
                        </div>
                        <ul class="member-list">
                            <li>Tích 3% điểm thưởng mỗi đơn</li>
                            <li>Tặng voucher 50.000đ ngày sinh nhật</li>
                            <li>Freeship bán kính 5km Cao Lãnh</li>
                        </ul>
                    </div>
                </div>

                <div class="col-12 col-md-6 col-lg-3">
                    <div class="member-card is-gold h-100">
                        <span class="member-tier-en" style="color: #9C7A44;">Atelier Gold</span>
                        <h4 class="serif-title fw-bold mb-1" style="color: #7A3B3B; font-size: 21px;">Thành Viên Vàng</h4>
                        <div class="mb-3 pb-3 border-bottom" style="font-size: 13px; color: #5C4B44; border-color: #E5D7C1 !important;">
                            Chi tiêu: 3.000.000đ – 8.000.000đ
                        </div>
                        <ul class="member-list">
                            <li>Tích 5% điểm thưởng mỗi đơn</li>
                            <li>Tặng gói dưỡng hoa cao cấp FloraLife</li>
                            <li>Freeship toàn bộ nội ô TP. Cao Lãnh</li>
                            <li>Giảm 5% cho đơn hoa sự kiện</li>
                        </ul>
                    </div>
                </div>

                <div class="col-12 col-md-6 col-lg-3">
                    <div class="member-card is-vip h-100">
                        <span class="member-tier-en" style="color: #D4B475;">Royale VIP</span>
                        <h4 class="serif-title fw-bold mb-1 text-white" style="font-size: 21px;">Kim Cương (VIP)</h4>
                        <div class="mb-3 pb-3 border-bottom" style="font-size: 13px; color: #D4B475; border-color: rgba(255,255,255,0.12) !important;">
                            Chi tiêu trên 8.000.000đ
                        </div>
                        <ul class="member-list">
                            <li>Tích 8% điểm thưởng mọi đơn hàng</li>
                            <li>Tặng bó hoa tri ân độc bản ngày sinh nhật</li>
                            <li>Ưu tiên nghệ nhân trưởng cắm riêng</li>
                            <li>Bảo hành độ tươi 48h (đổi mới 100%)</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <script>
// @ts-nocheck
function updateFlashCountdown() {
    var now = new Date();
    var endOfDay = new Date(now.getFullYear(), now.getMonth(), now.getDate(), 23, 59, 59);
    var diff = Math.floor((endOfDay - now) / 1000);
    if (diff < 0) diff = 0;

    var hours = Math.floor(diff / 3600);
    var minutes = Math.floor((diff % 3600) / 60);
    var seconds = diff % 60;

    var elH = document.getElementById('flashHours');
    var elM = document.getElementById('flashMinutes');
    var elS = document.getElementById('flashSeconds');
    if (elH) elH.innerText = (hours < 10 ? '0' : '') + hours;
    if (elM) elM.innerText = (minutes < 10 ? '0' : '') + minutes;
    if (elS) elS.innerText = (seconds < 10 ? '0' : '') + seconds;
}
setInterval(updateFlashCountdown, 1000);
updateFlashCountdown();

function copyVoucher(code) {
    navigator.clipboard.writeText(code).then(function () {
        alert('Đã sao chép mã giảm giá: ' + code + '. Bạn có thể dán vào ô Mã Giảm Giá tại trang Giỏ Hàng!');
    }, function () {
        alert('Mã giảm giá của bạn là: ' + code);
    });
}
</script>
</asp:Content>