<%@ Page Title="Ưu Đãi & Tri Ân | HuynhTram Flowers" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Promotions.aspx.cs" Inherits="HuynhTramFlowers.Promotions" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 1. HERO BANNER -->
    <section class="py-5" style="background: linear-gradient(135deg, #FFFBF7 0%, #F5EAE1 100%); border-bottom: 1px solid #EFE8E1;">
        <div class="container text-center py-4">
            <span class="badge-botanical mb-3 d-inline-block">HUYNHTRAM PRIVILEGE</span>
            <h1 class="serif-title mb-3" style="color: #7A3B3B; font-size: 38px;">Hương Sắc Tri Ân & Mã Ưu Đãi Độc Quyền</h1>
            <p class="mx-auto text-muted" style="max-width: 650px; font-size: 15px; line-height: 1.8;">
                Mỗi nhành hoa là một tấm chân tình. HuynhTram Flowers trân quý và gửi gắm những đặc quyền ngọt ngào nhất 
                dành riêng cho khách hàng thân thiết tại Cao Lãnh và toàn quốc.
            </p>
        </div>
    </section>

    <!-- 2. FLASH SALE COUNTDOWN -->
    <section class="py-5">
        <div class="container">
            <div class="p-4 p-md-5 rounded-4 shadow-sm" style="background-color: #2A1B14; color: #FFFBF7;">
                <div class="row align-items-center g-4">
                    <div class="col-lg-6">
                        <span class="badge bg-warning text-dark px-3 py-2 rounded-pill fw-bold mb-3" style="font-size: 13px;">⚡ GIỜ VÀNG HOA TƯƠI</span>
                        <h2 class="serif-title text-white mb-3" style="font-size: 32px;">Đóa Hồng Yêu Thương - Giảm Đến 30%</h2>
                        <p style="color: #D6CBC4; font-size: 14.5px; line-height: 1.7;" class="mb-4">
                            Cơ hội sở hữu những mẫu hoa nhập khẩu và thiết kế thủ công độc bản với mức giá ưu ái nhất hôm nay. 
                            Số lượng hoa tươi trong ngày có giới hạn!
                        </p>
                        <!-- Countdown Timer -->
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

    <!-- 3. DANH SÁCH MÃ GIẢM GIÁ (VOUCHER) -->
    <section class="py-5" style="background-color: #FFFDF9;">
        <div class="container">
            <div class="text-center mb-5">
                <span class="badge-botanical mb-2">GIFT VOUCHER</span>
                <h2 class="serif-title" style="color: #7A3B3B;">Mã Giảm Giá Sẵn Sàng Lưu Lại</h2>
                <p class="text-muted" style="font-size: 14px;">Chạm nút "Sao chép mã" để áp dụng trực tiếp tại bước thanh toán</p>
            </div>

            <div class="row g-4">
                <asp:Repeater ID="rptVouchers" runat="server">
                    <ItemTemplate>
                        <div class="col-12 col-md-6 col-lg-4">
                            <div class="card h-100 border-0 shadow-sm rounded-4 overflow-hidden position-relative" style="background-color: #FFFFFF; border-left: 5px solid #872F35 !important;">
                                <div class="card-body p-4">
                                    <div class="d-flex justify-content-between align-items-center mb-3">
                                        <span class="badge px-3 py-2 rounded-pill fw-bold" style="background-color: #FBEEE3; color: #7A3B3B; font-size: 14px; letter-spacing: 1px;">
                                            <%# Eval("Code") %>
                                        </span>
                                        <span class="text-success fw-bold" style="font-size: 13px;">
                                            ● Còn <%# Eval("SoLuongConLai") %> lượt
                                        </span>
                                    </div>
                                    <h5 class="fw-bold mb-2" style="color: #2A1B14; font-size: 18px;">
                                        Giảm <%# Eval("PhanTramGiam") %>% (Tối đa <%# string.Format("{0:N0}đ", Eval("SoTienGiamToiDa")) %>)
                                    </h5>
                                    <p class="text-muted mb-3" style="font-size: 13px; min-height: 40px;">
                                        <%# Eval("MoTa") %>
                                    </p>
                                    <div class="d-flex justify-content-between align-items-center pt-3 border-top" style="font-size: 12.5px; color: #6E5A52;">
                                        <div>
                                            <span>Đơn tối thiểu: <strong><%# string.Format("{0:N0}đ", Eval("DonHangToiThieu")) %></strong></span><br />
                                            <span>HSD: <strong><%# string.Format("{0:dd/MM/yyyy}", Eval("NgayKetThuc")) %></strong></span>
                                        </div>
                                        <button type="button" class="btn btn-sm btn-dark px-3 py-2 rounded-pill" style="background-color: #872F35; border: none; font-size: 12px;" onclick="copyVoucher('<%# Eval("Code") %>')">
                                            Sao chép
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <!-- 4. CHÍNH SÁCH HẠNG THÀNH VIÊN VIP & TÍCH ĐIỂM -->
    <section class="py-5">
        <div class="container">
            <div class="text-center mb-5">
                <span class="badge-botanical mb-2">MEMBERSHIP TIERS</span>
                <h2 class="serif-title" style="color: #7A3B3B;">Hạng Thành Viên & Đặc Quyền Tích Điểm</h2>
                <p class="text-muted mx-auto" style="max-width: 600px; font-size: 14px;">
                    Mỗi lần trao gửi hoa tươi là một dấu ấn tích lũy. Càng đồng hành nhiều cùng HuynhTram, 
                    bạn càng nhận được nhiều ưu đãi nâng niu.
                </p>
            </div>

            <div class="row g-4">
                <div class="col-12 col-md-6 col-lg-3">
                    <div class="card h-100 border-0 shadow-sm rounded-4 text-center p-4" style="background: #FFFFFF; border-top: 4px solid #A17A54 !important;">
                        <div class="mb-3" style="font-size: 36px;">🥉</div>
                        <h4 class="serif-title fw-bold mb-2" style="color: #2A1B14;">Thành Viên Đồng</h4>
                        <div class="text-muted mb-3" style="font-size: 12.5px;">Chi tiêu: 0đ - 1.000.000đ</div>
                        <ul class="list-unstyled text-start text-muted" style="font-size: 13px; line-height: 2;">
                            <li>✔ Tích 1% điểm thưởng mỗi đơn</li>
                            <li>✔ Tặng thiệp viết tay miễn phí</li>
                            <li>✔ Cập nhật bộ sưu tập mới sớm</li>
                        </ul>
                    </div>
                </div>

                <div class="col-12 col-md-6 col-lg-3">
                    <div class="card h-100 border-0 shadow-sm rounded-4 text-center p-4" style="background: #FFFFFF; border-top: 4px solid #8E9AAF !important;">
                        <div class="mb-3" style="font-size: 36px;">🥈</div>
                        <h4 class="serif-title fw-bold mb-2" style="color: #2A1B14;">Thành Viên Bạc</h4>
                        <div class="text-muted mb-3" style="font-size: 12.5px;">Chi tiêu: 1.000.000đ - 3.000.000đ</div>
                        <ul class="list-unstyled text-start text-muted" style="font-size: 13px; line-height: 2;">
                            <li>✔ Tích 3% điểm thưởng mỗi đơn</li>
                            <li>✔ Tặng voucher 50.000đ ngày sinh nhật</li>
                            <li>✔ Freeship bán kính 5km Cao Lãnh</li>
                        </ul>
                    </div>
                </div>

                <div class="col-12 col-md-6 col-lg-3">
                    <div class="card h-100 border-0 shadow-sm rounded-4 text-center p-4" style="background: #FFFFFF; border-top: 4px solid #D1B073 !important;">
                        <div class="mb-3" style="font-size: 36px;">🥇</div>
                        <h4 class="serif-title fw-bold mb-2" style="color: #7A3B3B;">Thành Viên Vàng</h4>
                        <div class="text-muted mb-3" style="font-size: 12.5px;">Chi tiêu: 3.000.000đ - 8.000.000đ</div>
                        <ul class="list-unstyled text-start text-muted" style="font-size: 13px; line-height: 2;">
                            <li>✔ Tích 5% điểm thưởng mỗi đơn</li>
                            <li>✔ Tặng gói dưỡng hoa cao cấp FloraLife</li>
                            <li>✔ Freeship toàn bộ nội ô TP. Cao Lãnh</li>
                            <li>✔ Giảm 5% cho đơn hoa sự kiện</li>
                        </ul>
                    </div>
                </div>

                <div class="col-12 col-md-6 col-lg-3">
                    <div class="card h-100 border-0 shadow-sm rounded-4 text-center p-4" style="background: #FAF6F0; border: 2px solid #D1B073 !important;">
                        <div class="mb-3" style="font-size: 36px;">💎</div>
                        <h4 class="serif-title fw-bold mb-2" style="color: #872F35;">Kim Cương (VIP)</h4>
                        <div class="text-muted mb-3" style="font-size: 12.5px;">Chi tiêu trên 8.000.000đ</div>
                        <ul class="list-unstyled text-start text-muted" style="font-size: 13px; line-height: 2;">
                            <li>✔ Tích 8% điểm thưởng mọi đơn hàng</li>
                            <li>✔ Tặng bó hoa tri ân độc bản ngày sinh nhật</li>
                            <li>✔ Ưu tiên nghệ nhân trưởng cắm riêng</li>
                            <li>✔ Bảo hành độ tươi 48h (đổi mới 100%)</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- SCRIPT ĐẾM NGƯỢC -->
    <script>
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
            navigator.clipboard.writeText(code).then(function() {
                alert('Đã sao chép mã giảm giá: ' + code + '. Bạn có thể dán vào ô Mã Giảm Giá tại trang Giỏ Hàng!');
            }, function() {
                alert('Mã giảm giá của bạn là: ' + code);
            });
        }
    </script>
</asp:Content>
