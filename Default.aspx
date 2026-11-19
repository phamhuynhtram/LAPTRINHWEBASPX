<%@ Page Title="Trang Chủ" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="HuynhTramFlowers.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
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
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 1. HERO SECTION (Chuẩn theo Media 1) -->
    <section class="hero-section">
        <div class="container">
            <div class="row align-items-center g-4">
                <!-- Left: Branding & Metrics -->
                <div class="col-12 col-lg-5 pe-lg-4">
                    <div>
                        <div class="hero-title-main">HUYNHTRAM</div>
                        <span class="hero-title-sub">FLOWERS</span>
                    </div>

                    <div class="hero-description">
                        Những tác phẩm hoa tươi nghệ thuật được kết tạo thủ công từ các loài hoa theo mùa quý hiếm, tuyển chọn bền vững từ các nông trại sớm mai và đầm hoa xứ sen Đồng Tháp.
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

                <!-- Right: Hero Carousel -->
                <div class="col-12 col-lg-7">
                    <div id="heroCarousel" class="carousel slide carousel-fade hero-carousel-wrap" data-bs-ride="carousel" data-bs-interval="4500">
                        <div class="carousel-indicators">
                            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active"></button>
                            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1"></button>
                        </div>
                        <div class="carousel-inner h-100">
                            <div class="carousel-item active h-100">
                                <img src="<%= ResolveUrl("~/Content/images/banner.png") %>" alt="HuynhTram Workshop 1" />
                            </div>
                            <div class="carousel-item h-100">
                                <img src="<%= ResolveUrl("~/Content/images/banner2.png") %>" alt="HuynhTram Workshop 2" />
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

    <!-- 2. HUYNHTRAM SIGNATURE COLLECTION (Chuẩn theo Media 2) -->
    <section class="py-5" style="background-color: #F4F0F0;">
        <div class="container">
            <!-- Header Section with Title and Pill Filters -->
            <div class="row align-items-end mb-4 gy-3">
                <div class="col-12 col-lg-5">
                    <div style="font-family: var(--font-mono); font-size: 12px; color: #4D433B; letter-spacing: 1.5px; text-transform: uppercase;">
                        HUYNHTRAM SIGNATURE COLLECTION
                    </div>
                    <h2 class="serif-title mt-2 mb-2" style="font-size: 2.2rem; line-height: 1.2;">
                        BLOOMS CRAFTED TO SPEAK WHAT WORDS CANNOT.
                    </h2>
                    <p style="font-family: var(--font-mono); font-size: 13px; color: #362C29; margin: 0; line-height: 1.6;">
                        Những tác phẩm hoa được cắm gửi gắm yêu thương, tỏ lòng tri ân sâu sắc và lưu giữ những kỷ niệm thiêng liêng nhất đời người.
                    </p>
                </div>

                <div class="col-12 col-lg-7">
                    <div class="pill-tabs-wrap">
                        <button type="button" class="pill-tab-btn active" data-filter="all">Tất Cả Bộ Sưu Tập</button>
                        <button type="button" class="pill-tab-btn" data-filter="pastel">Hồng Phấn & Pastel</button>
                        <button type="button" class="pill-tab-btn" data-filter="gold">Sắc Vàng Hoàng Gia</button>
                        <button type="button" class="pill-tab-btn" data-filter="red">Đỏ Nhung Kiêu Kỳ</button>
                        <button type="button" class="pill-tab-btn" data-filter="bespoke">Bespoke Cao Cấp</button>
                    </div>
                </div>
            </div>

            <!-- Flower Cards Grid (Repeater) -->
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
                    XEM TẤT CẢ 20+ BÓ HOA HUYNHTRAM →
                </a>
            </div>
        </div>
    </section>

    <!-- 3. GARDEN OF POETRY & CARE RITUALS (Chuẩn theo Media 3) -->
    <section class="garden-poetry-section">
        <div class="container">
            <!-- Header title -->
            <div class="text-center mb-5">
                <div style="font-family: var(--font-body); font-size: 14px; color: #8F634E; text-transform: uppercase; letter-spacing: 3px; font-weight: 600;">
                    GARDEN OF POETRY
                </div>
                <h2 class="serif-title my-2" style="font-size: 2.8rem;">
                    Petals Written in Warm Light
                </h2>
                <div class="mx-auto" style="max-width: 680px; font-family: var(--font-body); color: #6E5A52; font-size: 15px;">
                    Mỗi cành hoa tại tiệm HuynhTram thầm thì một câu chuyện trìu mến. Chúng tôi tự tay tuyển chọn những đóa hoa tinh túy sớm mai, nâng niu bọc từng nếp giấy lụa để gửi trao trọn vẹn những dịu dàng nhất của bạn.
                </div>
            </div>

            <!-- Two Rounded Columns -->
            <div class="row g-4 align-items-stretch">
                <!-- Left Box: Little Gestures -->
                <div class="col-12 col-lg-7">
                    <div class="poetry-box-left d-flex flex-column justify-content-between">
                        <div>
                            <div style="font-family: var(--font-body); font-size: 11px; letter-spacing: 1.5px; color: #857273; font-weight: 600;">
                                NHỮNG CỬ CHỈ TINH TẾ TẠI HUYNHTRAM
                            </div>

                            <div class="gesture-item">
                                <span class="gesture-num">01</span>
                                <div>
                                    <div class="gesture-title">Thu Hái Sớm Mai (Fresh Morning Harvest)</div>
                                    <p class="gesture-desc">
                                        Thu hái khi ánh bình minh vừa rạng và giọt sương mai chưa kịp tan, giữ trọn vẹn nét nguyên sơ rạng rỡ và thuần khiết nhất của đất trời.
                                    </p>
                                </div>
                            </div>

                            <div class="gesture-item">
                                <span class="gesture-num">02</span>
                                <div>
                                    <div class="gesture-title">Nghệ Thuật Cắm Hoa Thủ Công (Mindful Artistry)</div>
                                    <p class="gesture-desc">
                                        Tỉ mỉ cắm từng cành hoa không dùng hóa chất bảo quản độc hại, ôm ấp nhẹ nhàng trong giấy lụa sinh học và dải ruy băng cotton mềm mại.
                                    </p>
                                </div>
                            </div>

                            <div class="gesture-item">
                                <span class="gesture-num">03</span>
                                <div>
                                    <div class="gesture-title">Thiệp Chúc Viết Tay (Handwritten Notes)</div>
                                    <p class="gesture-desc">
                                        Đính kèm một phong thư giấy nến cổ điển, nơi những lời chúc chân thành từ trái tim bạn được nắn nót viết tay lưu giữ bền lâu qua thời gian.
                                    </p>
                                </div>
                            </div>
                        </div>

                        <div style="font-family: var(--font-body); font-size: 11px; color: #857273; letter-spacing: 1.5px; font-weight: 600; padding-top: 25px;">
                            CRAFTED WITH SOFTNESS IN EVERY PETAL
                        </div>
                    </div>
                </div>

                <!-- Right Box: Care Rituals -->
                <div class="col-12 col-lg-5">
                    <div class="poetry-box-right d-flex flex-column justify-content-between">
                        <div>
                            <div style="font-family: var(--font-body); font-size: 11px; letter-spacing: 1.5px; color: #857273; font-weight: 600;">
                                QUY TRÌNH CHĂM HOA TƯƠI SẮC
                            </div>
                            <div class="serif-title my-2" style="font-size: 1.6rem; color: #2B1810;">
                                3 Bước Đơn Giản Cho Hoa Tươi Suốt 7 Ngày
                            </div>
                            <p style="font-family: var(--font-mono); font-size: 13px; color: #332B2C; line-height: 1.5;">
                                Yêu hoa là khi ta nâng niu hoa thật dịu dàng. Chỉ cần dành 2 phút mỗi ngày với những cử chỉ sau:
                            </p>

                            <!-- Step 1 -->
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

                            <!-- Step 2 -->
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

                            <!-- Step 3 -->
                            <div class="care-card-item">
                                <img src="<%= ResolveUrl("~/Content/images/pain.png") %>" alt="Water" />
                                <div>
                                    <div style="font-family: var(--font-mono); font-size: 14px; font-weight: bold; color: #2B1810;">
                                        Thay Nước Sạch Hằng Ngày
                                    </div>
                                    <div style="font-family: var(--font-mono); font-size: 11.5px; color: #4D1318;">
                                        Thay nước sạch mỗi sáng và thêm chút dưỡng hoa để từng búp hoa hé nở.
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

    <!-- 4. CUSTOMER REVIEWS CAROUSEL -->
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
                                    "Đặt hoa giao hỏa tốc 2 giờ đến cơ quan của vợ, lúc đầu lo sợ đường đi hoa bị dập nhưng shop đóng gói và giao cực kỳ cẩn thận. Vợ mình rất xúc động. Cảm ơn HuynhTram Flowers đã giúp người đàn ông khô khan gửi gắm trọn vẹn yêu thương."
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
        // Kiểm tra đăng nhập khi bấm đặt hoa ở card
        function onCardOrderClick(flowerId, detailUrl) {
            var isLoggedIn = <%= (Session["User"] != null) ? "true" : "false" %>;
            if (!isLoggedIn) {
                promptLogin(detailUrl);
            } else {
                window.location.href = detailUrl;
            }
        }
    </script>
</asp:Content>
