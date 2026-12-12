<%@ Page Title="Trang Chủ" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="HuynhTramFlowers.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;0,700;1,500;1,600&display=swap" rel="stylesheet" />
    <style>
        .carousel-indicators [data-bs-target] {
            width: 30px;
            height: 4px;
            border-radius: 2px;
            background-color: #FFFFFF;
            opacity: 0.6;
        }
        .carousel-indicators .active {
            opacity: 1;
            background-color: var(--gold-accent);
        }

        .hero-title-main {
            font-family: 'Playfair Display', Georgia, serif !important;
            font-weight: 700 !important;
            font-size: 4.1rem !important;
            letter-spacing: 6px !important;
            line-height: 1.05 !important;
            color: #241611 !important;
            margin-bottom: 4px !important;
        }
        .hero-title-sub {
            font-family: 'Playfair Display', Georgia, serif !important;
            font-style: italic !important;
            font-weight: 600 !important;
            font-size: 1.85rem !important;
            letter-spacing: 9px !important;
            color: #872F35 !important;
            display: inline-block !important;
        }
        .haute-banner-frame {
    border-radius: 30px !important;
    padding: 5px;
    background-color: rgba(253, 249, 243, 0.85);
    border: 1px solid rgba(209, 176, 115, 0.45);
    box-shadow: 0 14px 36px rgba(42, 27, 20, 0.06);
    overflow: hidden;
}

.haute-banner-frame .carousel-inner,
.haute-banner-frame .carousel-item,
.haute-banner-frame .carousel-item img {
    border-radius: 25px !important;
}
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="hero-section">
        <div class="container">
            <div class="row align-items-center g-4">
                <div class="col-12 col-lg-5 pe-lg-4">
                    <div>
                        <div class="hero-title-main">HAUTE</div>
                        <span class="hero-title-sub">FLOWERS</span>
                    </div>

                    <div class="hero-description">
                       Những bó hoa được chăm chút tỉ mỉ từ nguồn hoa tươi theo mùa, được tuyển chọn kỹ lưỡng để giữ trọn hương thơm và nét đẹp tự nhiên nhất.
                    </div>

                    <div class="hero-highlights">
                        <div class="row text-center text-sm-start">
                            <div class="col-4">
                                <div class="hero-highlight-val">100%</div>
                                <div class="hero-highlight-lbl">TUYỂN CHỌN HÀNG NGÀY</div>
                            </div>
                            <div class="col-4">
                                <div class="hero-highlight-val">02 GIỜ</div>
                                <div class="hero-highlight-lbl">GIAO HỎA TỐC CAO LÃNH</div>
                            </div>
                            <div class="col-4">
                                <div class="hero-highlight-val">BESPOKE</div>
                                <div class="hero-highlight-lbl">THIẾT KẾ ĐỘC BẢN</div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-12 col-lg-7">
                    <div id="heroCarousel" class="carousel slide carousel-fade hero-carousel-wrap haute-banner-frame" data-bs-ride="carousel" data-bs-interval="4500">
                        <div class="carousel-indicators">
                            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active"></button>
                            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1"></button>
                        </div>
                        <div class="carousel-inner h-100">
                            <div class="carousel-item active h-100">
                                <img src="<%= ResolveUrl("~/Content/images/banner.png?v=2") %>" alt="HAUTE Workshop 1" />
                            </div>
                            <div class="carousel-item h-100">
                                <img src="<%= ResolveUrl("~/Content/images/panner2.png") %>" alt="HAUTE Workshop 2" />
                            </div>
                        </div>
                        <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
                            <span class="carousel-control-prev-icon"></span>
                        </button>
                        <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
                            <span class="carousel-control-next-icon"></span>
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="py-5" style="background-color: #F4F0F0;">
        <div class="container">
            <div class="row align-items-end mb-4 gy-3">
                <div class="col-12 col-lg-5">
                    <div style="font-family: var(--font-mono); font-size: 12px; color: #4D433B; letter-spacing: 1.5px; text-transform: uppercase;">
                        HAUTE SIGNATURE COLLECTION
                    </div>
                    <h2 class="serif-title mt-2 mb-2" style="font-size: 2.2rem; line-height: 1.2;">
                        BLOOMS CRAFTED TO SPEAK WHAT WORDS CANNOT.
                    </h2>
                    <p style="font-family: var(--font-mono); font-size: 13px; color: #362C29; margin: 0; line-height: 1.6;">
                        Những tác phẩm hoa được cắm gửi gắm yêu thương, tỏ lòng tri ân sâu sắc và lưu giữ những kỷ niệm đáng nhớ.
                    </p>
                </div>

                <div class="col-12 col-lg-7">
                    <div class="pill-tabs-wrap">
                        <button type="button" class="pill-tab-btn active" data-filter="all">Tất Cả Bộ Sưu Tập</button>
                        <button type="button" class="pill-tab-btn" data-filter="pastel">Hồng Phấn &amp; Pastel</button>
                        <button type="button" class="pill-tab-btn" data-filter="gold">Sắc Vàng Hoàng Gia</button>
                        <button type="button" class="pill-tab-btn" data-filter="bespoke">Bespoke Cao Cấp</button>
                    </div>
                </div>
            </div>

            <div class="row g-4 justify-content-center pt-3">
                <asp:Repeater ID="rptFeaturedFlowers" runat="server">
                    <ItemTemplate>
                        <div class="col-12 col-sm-6 col-md-4 col-xl-3 flower-card-col" data-category='<%# GetCategoryGroup(Eval("TenDanhMuc").ToString()) %>'>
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
            </div>

            <div class="text-center mt-5">
                <a href="<%= ResolveUrl("~/Flowers.aspx") %>" class="btn btn-outline-dark px-4 py-2" style="border-radius: 20px; font-weight: 600; font-size: 13px; letter-spacing: 1px;">
                    XEM TẤT CẢ BÓ HOA TRONG SHOP →
                </a>
            </div>
        </div>
    </section>

    <section class="garden-poetry-section">
        <div class="container">
            <div class="text-center mb-5">
                <div style="font-family: var(--font-body); font-size: 14px; color: #8F634E; text-transform: uppercase; letter-spacing: 3px; font-weight: 600;">
                    GARDEN OF POETRY
                </div>
                <h2 class="serif-title my-2" style="font-size: 2.8rem;">
                    Gói Trọn Tâm Tình Trong Từng Nhành Hoa
                </h2>
                <div class="mx-auto" style="max-width: 680px; font-family: var(--font-body); color: #6E5A52; font-size: 15px;">
                    Dù là một dịp kỷ niệm đặc biệt hay chỉ đơn giản là ngày muốn làm ai đó mỉm cười, HAUTE luôn sẵn sàng cùng bạn tạo nên những bó hoa mang đậm dấu ấn riêng.
                </div>
            </div>

            <div class="row g-4 align-items-stretch">
                <div class="col-12 col-lg-7">
                    <div class="poetry-box-left d-flex flex-column justify-content-between">
                        <div>
                            <div style="font-family: var(--font-body); font-size: 11px; letter-spacing: 1.5px; color: #857273; font-weight: 600;">
                                ĐIỀU LÀM NÊN HAUTE
                            </div>

                            <div class="gesture-item">
                                <span class="gesture-num">01</span>
                                <div>
                                    <div class="gesture-title">Tuyển Chọn Tươi Mới Mỗi Sáng</div>
                                    <p class="gesture-desc">
                                        Cắt tại vườn từ lúc tờ mờ sáng khi cánh hoa còn ngậm sương, giữ trọn độ tươi mới và sắc màu rạng rỡ nhất khi đến tay bạn.
                                    </p>
                                </div>
                            </div>

                            <div class="gesture-item">
                                <span class="gesture-num">02</span>
                                <div>
                                    <div class="gesture-title">Thiết Kế & Bó Thủ Công</div>
                                    <p class="gesture-desc">
                                        Chăm chút từng cành hoa hoàn toàn tự nhiên, nói không với hóa chất độc hại. Kết hợp cùng giấy lụa sinh học và ruy băng cotton mềm mại.
                                    </p>
                                </div>
                            </div>

                            <div class="gesture-item">
                                <span class="gesture-num">03</span>
                                <div>
                                    <div class="gesture-title">Thiệp Tay Đính Kèm</div>
                                    <p class="gesture-desc">
                                        Tặng kèm phong thư giấy nến tinh tế, giúp bạn trao đi những lời chúc chân thành bằng nét chữ viết tay ấm áp.
                                    </p>
                                </div>
                            </div>
                        </div>

                        <div style="font-family: var(--font-body); font-size: 11px; color: #857273; letter-spacing: 1.5px; font-weight: 600; padding-top: 25px;">
                            CHĂM CHÚT TỪNG CÁNH HOA NHỎ
                        </div>
                    </div>
                </div>

                <div class="col-12 col-lg-5">
                    <div class="poetry-box-right d-flex flex-column justify-content-between">
                        <div>
                            <div style="font-family: var(--font-body); font-size: 11px; letter-spacing: 1.5px; color: #857273; font-weight: 600;">
                                MẸO CHĂM HOA TƯƠI SẮC
                            </div>
                            <div class="serif-title my-2" style="font-size: 1.6rem; color: #2B1810;">
                                3 Bước Đơn Giản Cho Hoa Tươi Suốt 7 Ngày
                            </div>
                            <p style="font-family: var(--font-mono); font-size: 13px; color: #332B2C; line-height: 1.5;">
                                Yêu hoa là khi ta nâng niu hoa thật dịu dàng. Chỉ cần dành 2 phút mỗi ngày với những cử chỉ sau:
                            </p>

                            <div class="care-card-item">
                                <img src="<%= ResolveUrl("~/Content/images/cut.png") %>" alt="Cut" />
                                <div>
                                    <div style="font-family: var(--font-mono); font-size: 14px; font-weight: bold; color: #2B1810;">
                                        Cắt Vát Cuống 45°
                                    </div>
                                    <div style="font-family: var(--font-mono); font-size: 11.5px; color: #4D1318;">
                                        Cắt chéo gốc hoa ngập trong nước để mạch hoa hút nước thông suốt.
                                    </div>
                                </div>
                            </div>

                            <div class="care-card-item">
                                <img src="<%= ResolveUrl("~/Content/images/tem.png") %>" alt="Space" />
                                <div>
                                    <div style="font-family: var(--font-mono); font-size: 14px; font-weight: bold; color: #2B1810;">
                                        Không Gian Thoáng Mát
                                    </div>
                                    <div style="font-family: var(--font-mono); font-size: 11.5px; color: #4D1318;">
                                        Đặt bình hoa nơi gió thoảng nhẹ, tránh nắng gắt và luồng quạt mạnh.
                                    </div>
                                </div>
                            </div>

                            <div class="care-card-item">
                                <img src="<%= ResolveUrl("~/Content/images/pain.png") %>" alt="Water" />
                                <div>
                                    <div style="font-family: var(--font-mono); font-size: 14px; font-weight: bold; color: #2B1810;">
                                        Tưới Nước Sạch Hằng Ngày
                                    </div>
                                    <div style="font-family: var(--font-mono); font-size: 11.5px; color: #4D1318;">
                                        Tưới nước sạch mỗi sáng và thêm chút dưỡng hoa để từng búp hoa hé nở.
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="pt-3 text-end">
                            <a href="<%= ResolveUrl("~/CareTips.aspx") %>" style="font-size: 12px; font-weight: 600; color: #7A3B3B;">
                                Xem cẩm nang chăm sóc chi tiết từng loài hoa →
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="py-5" style="background-color: #FAF6F0; border-top: 1px dashed #D1B073;">
        <div class="container text-center">
            <span style="font-size: 12px; letter-spacing: 2px; text-transform: uppercase; color: #8F634E; font-weight: bold;">
                LỜI YÊU THƯƠNG TỪ KHÁCH HÀNG
            </span>
            <h2 class="serif-title my-2" style="font-size: 2.2rem;">Những Khoảnh Khắc Hạnh Phúc</h2>

            <div class="row justify-content-center mt-4">
                <div class="col-12 col-md-8">
                    <div id="reviewCarousel" class="carousel slide" data-bs-ride="carousel">
                        <div class="carousel-inner">
                            <div class="carousel-item active">
                                <div style="font-size: 20px; color: #C9A961;" class="mb-2">★★★★★</div>
                                <p class="fst-italic" style="font-size: 16px; color: #494038; line-height: 1.8;">
                                    "Bó hoa hồng O'Hara mình đặt tặng mẹ dịp sinh nhật thực sự đẹp hơn cả mong đợi. Hoa tươi rói, hương thơm dịu nhẹ ngát cả gian phòng khách. Nét chữ viết thiệp tay của các bạn nghệ nhân rất nắn nót và có hồn!"
                                </p>
                                <div class="fw-bold" style="color: #2A1B14;">Chị Lê Thảo My</div>
                                <small class="text-muted">Khách hàng tại Phường 1, TP. Cao Lãnh</small>
                            </div>
                            <div class="carousel-item">
                                <div style="font-size: 20px; color: #C9A961;" class="mb-2">★★★★★</div>
                                <p class="fst-italic" style="font-size: 16px; color: #494038; line-height: 1.8;">
                                    "Đặt hoa giao hỏa tốc 2 giờ đến cơ quan của vợ, lúc đầu lo sợ đường đi hoa bị dập nhưng shop đóng gói và giao cực kỳ cẩn thận. Vợ mình rất xúc động. Cảm ơn HAUTE Flowers đã giúp người đàn ông khô khan gửi gắm trọn vẹn yêu thương."
                                </p>
                                <div class="fw-bold" style="color: #2A1B14;">Anh Trần Minh Khoa</div>
                                <small class="text-muted">Kỷ niệm ngày cưới 5 năm</small>
                            </div>
                        </div>
                        <button class="carousel-control-prev" type="button" data-bs-target="#reviewCarousel" data-bs-slide="prev" style="filter: invert(1);">
                            <span class="carousel-control-prev-icon"></span>
                        </button>
                        <button class="carousel-control-next" type="button" data-bs-target="#reviewCarousel" data-bs-slide="next" style="filter: invert(1);">
                            <span class="carousel-control-next-icon"></span>
                        </button>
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