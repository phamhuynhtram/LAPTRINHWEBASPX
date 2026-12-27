<%@ Page Title="Mẹo & Cẩm Nang Chăm Sóc Hoa Tươi | HAUTE Flowers" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="CareTips.aspx.cs" Inherits="HuynhTramFlowers.CareTips" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .article-card {
            cursor: pointer;
            transition: transform 0.25s ease, box-shadow 0.25s ease;
        }
        .article-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 28px rgba(42, 27, 20, 0.08) !important;
        }
        .article-detail-link {
            color: #872F35;
            font-weight: 700;
            text-decoration: none;
            transition: color 0.2s ease;
        }
        .article-card:hover .article-detail-link {
            color: #5C1D22;
        }
        .article-modal-img {
            width: 100%;
            max-height: 320px;
            object-fit: cover;
            border-radius: 16px;
            border: 1px solid #EFE8E1;
        }
        .article-modal-body-text {
            font-size: 14.5px;
            line-height: 1.85;
            color: #3D2E29;
            white-space: pre-line;
        }

        /* Khối Bí Quyết Nghệ Nhân cỡ vừa hài hòa */
        .artisan-secret-card {
            max-width: 1160px;
            margin: 0 auto;
            background: #FFFFFF;
            border: 1px solid #EFE8E1;
            border-radius: 22px;
            padding: 36px 44px;
        }
        .editorial-recipe-box {
            background-color: #FFFDF9;
            border: 1px solid #EAE0D5;
            border-radius: 15px;
            padding: 18px 22px;
        }

        /* Khung tròn mềm cỡ vừa tinh tế */
        .floral-pebble-wrap {
            width: 375px;
            height: 375px;
            max-width: 100%;
            margin: 0 auto;
            padding: 11px;
            background: #FFFDF9;
            border: 1px solid rgba(201, 169, 97, 0.48);
            border-radius: 50% 50% 48% 52% / 52% 48% 52% 48%;
            box-shadow: 0 14px 32px rgba(42, 27, 20, 0.08);
        }
        .floral-pebble-wrap img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
            border-radius: inherit;
        }
        @media (max-width: 575.98px) {
            .artisan-secret-card {
                padding: 24px 18px;
            }
            .floral-pebble-wrap {
                width: 295px;
                height: 295px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5" style="background: linear-gradient(135deg, #FFFBF7 0%, #F3F3E4 100%); border-bottom: 1px solid #EFE8E1;">
        <div class="container text-center py-4">
            <span class="badge-botanical mb-3 d-inline-block">BOTANICAL CARE RITUALS</span>
            <h1 class="serif-title mb-3" style="color: #7A3B3B; font-size: 38px;">Nghệ Thuật Dưỡng Hoa - Giữ Trọn Hương Sắc</h1>
            <p class="mx-auto text-muted" style="max-width: 650px; font-size: 15px; line-height: 1.8;">
                Một bó hoa tươi không chỉ mang đến niềm vui lúc trao nhận, mà còn là người bạn đồng hành dịu dàng trong không gian sống. 
                Hãy cùng nghệ nhân HAUTE thực hiện các bước dưỡng hoa đơn giản để hoa nở bền đẹp đến 7-10 ngày.
            </p>
        </div>
    </section>

    <section class="py-5">
        <div class="container">
            <div class="text-center mb-5">
                <span class="badge-botanical mb-2">3 BƯỚC ĐƠN GIẢN</span>
                <h2 class="serif-title" style="color: #7A3B3B;">Chăm Hoa Tươi Lâu Hơn Tại Nhà</h2>
            </div>

            <div class="row g-4">
                <div class="col-12 col-md-4">
                    <div class="card h-100 border-0 shadow-sm rounded-4 p-4 text-center" style="background-color: #FFFFFF;">
                        <div class="mx-auto mb-3 p-3 rounded-circle d-flex align-items-center justify-content-center" style="width: 80px; height: 80px; background-color: #FBEEE3;">
                            <img src='<%= ResolveUrl("~/Content/images/cut.png") %>' alt="Cắt cành" style="width: 42px; height: 42px;" />
                        </div>
                        <h4 class="serif-title mb-3" style="color: #2A1B14; font-size: 20px;">1. Cắt Vát Gốc 45°</h4>
                        <p class="text-muted" style="font-size: 13.5px; line-height: 1.7;">
                            Dùng dao hoặc kéo thật sắc cắt chéo gốc 45 độ dưới vòi nước chảy. Việc này tối đa hóa diện tích hút nước 
                            và ngăn chặn các bọt khí làm nghẽn mạch dẫn của cành hoa.
                        </p>
                    </div>
                </div>

                <div class="col-12 col-md-4">
                    <div class="card h-100 border-0 shadow-sm rounded-4 p-4 text-center" style="background-color: #FFFFFF;">
                        <div class="mx-auto mb-3 p-3 rounded-circle d-flex align-items-center justify-content-center" style="width: 80px; height: 80px; background-color: #F3F3E4;">
                            <img src='<%= ResolveUrl("~/Content/images/tem.png") %>' alt="Nhiệt độ nước" style="width: 42px; height: 42px;" />
                        </div>
                        <h4 class="serif-title mb-3" style="color: #2A1B14; font-size: 20px;">2. Nước Mát &amp; Sạch</h4>
                        <p class="text-muted" style="font-size: 13.5px; line-height: 1.7;">
                            Rửa bình thật sạch trước khi cắm. Dùng nước mát tinh khiết (20-25°C). Tuốt bỏ toàn bộ phần lá ngập trong nước 
                            để vi khuẩn không phát triển làm thối nước và nhanh hỏng hoa.
                        </p>
                    </div>
                </div>

                <div class="col-12 col-md-4">
                    <div class="card h-100 border-0 shadow-sm rounded-4 p-4 text-center" style="background-color: #FFFFFF;">
                        <div class="mx-auto mb-3 p-3 rounded-circle d-flex align-items-center justify-content-center" style="width: 80px; height: 80px; background-color: #FBEEE3;">
                            <img src='<%= ResolveUrl("~/Content/images/pain.png") %>' alt="Không gian cắm" style="width: 42px; height: 42px;" />
                        </div>
                        <h4 class="serif-title mb-3" style="color: #2A1B14; font-size: 20px;">3. Không Gian Dịu Mát</h4>
                        <p class="text-muted" style="font-size: 13.5px; line-height: 1.7;">
                            Đặt bình hoa nơi thoáng khí, tránh ánh nắng mặt trời trực tiếp, quạt gió mạnh hoặc luồng hơi máy lạnh phả thẳng. 
                            Đặc biệt để xa các loại trái cây chín sinh khí ethylene.
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="py-4" style="background-color: #FFFDF9;">
        <div class="container">
            <div class="artisan-secret-card">
                <div class="row align-items-center g-4">
                    <div class="col-lg-7">
                        <span class="badge-botanical mb-2">BÍ QUYẾT NGHỆ NHÂN</span>
                        <h2 class="serif-title mb-2" style="color: #7A3B3B; font-size: 30px;">Công Thức Dưỡng Hoa Tự Nhiên Tại Nhà</h2>
                        <p class="text-muted mb-3" style="font-size: 14px; line-height: 1.75;">
                            Nếu không có sẵn gói bột dưỡng hoa chuyên dụng FloraLife kèm theo của HAUTE Flowers, 
                            bạn có thể dễ dàng tự pha chế dung dịch dưỡng hoa từ những nguyên liệu có sẵn:
                        </p>
                        <div class="editorial-recipe-box mb-3">
                            <div class="text-uppercase mb-1" style="font-size: 11px; letter-spacing: 1.4px; color: #9C7228; font-weight: 700;">
                                CÔNG THỨC 01
                            </div>
                            <strong class="serif-title d-block mb-1" style="color: #2A1B14; font-size: 16.5px;">Tỉ lệ vàng 3 thành phần tự nhiên</strong>
                            <p class="mb-0" style="font-size: 13.5px; color: #5C4A42; line-height: 1.65;">
                                1 Lít nước sạch + 1 thìa đường trắng (nuôi cánh) + 1 thìa nước cốt chanh tươi (cân bằng pH) + 2 giọt nước rửa chén hoặc giấm (diệt khuẩn).
                            </p>
                        </div>
                        <div class="editorial-recipe-box">
                            <div class="text-uppercase mb-1" style="font-size: 11px; letter-spacing: 1.4px; color: #9C7228; font-weight: 700;">
                                CÔNG THỨC 02
                            </div>
                            <strong class="serif-title d-block mb-1" style="color: #2A1B14; font-size: 16.5px;">Dung dịch nước có ga tinh khiết</strong>
                            <p class="mb-0" style="font-size: 13.5px; color: #5C4A42; line-height: 1.65;">
                                Pha 1/4 lon nước ngọt Sprite hoặc 7Up vào 3/4 bình nước sạch. Độ ngọt và tính axit nhẹ trong soda giúp hoa nở căng tràn sức sống.
                            </p>
                        </div>
                    </div>
                    <div class="col-lg-5">
                        <div class="floral-pebble-wrap">
                            <img src='<%= ResolveUrl("~/Content/images/hoa4.jpg") %>' alt="Flower Care" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="py-5">
        <div class="container">
            <div class="text-center mb-5">
                <span class="badge-botanical mb-2">HƯỚNG DẪN THEO LOÀI</span>
                <h2 class="serif-title" style="color: #7A3B3B;">Cẩm Nang Chăm Sóc Cho Từng Đóa Hoa</h2>
                <p class="text-muted" style="font-size: 14px;">Mỗi loài hoa có một đặc tính sinh học riêng biệt để tỏa sắc lâu bền nhất</p>
            </div>

            <div class="row g-4">
                <asp:Repeater ID="rptArticles" runat="server">
                    <ItemTemplate>
                        <div class="col-12 col-md-6 col-lg-4">
                            <div class="card h-100 border-0 shadow-sm rounded-4 overflow-hidden article-card" style="background: #FFFFFF;" data-id='<%# Eval("MaBaiViet") %>' onclick="openArticleModal(this)">
                                <div style="height: 200px; overflow: hidden;">
                                    <img src='<%# ResolveUrl(Eval("HinhAnh").ToString()) %>' class="w-100 h-100" style="object-fit: cover;" alt='<%# Eval("TieuDe") %>' />
                                </div>
                                <div class="card-body p-4 d-flex flex-column">
                                    <span class="badge px-3 py-1 rounded-pill mb-2 align-self-start article-cat" style="background-color: #FBEEE3; color: #7A3B3B; font-size: 11px;">
                                        <%# Eval("TenLoaiHoa") %>
                                    </span>
                                    <h5 class="serif-title mb-2 article-title" style="color: #2A1B14; font-size: 18px;">
                                        <%# Eval("TieuDe") %>
                                    </h5>
                                    <p class="text-muted flex-grow-1 article-summary" style="font-size: 13.5px; line-height: 1.6;">
                                        <%# Eval("TomTat") %>
                                    </p>

                                    <div class="d-none article-full-content"><%# Eval("NoiDung") %></div>

                                    <div class="pt-3 border-top d-flex justify-content-between align-items-center" style="font-size: 12px; color: #8F7F77;">
                                        <span class="article-views"><svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#777777" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" style="vertical-align: -3px; margin-right: 4px;"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg><%# Eval("LuotXem") %> lượt đọc</span>
                                        <span class="article-detail-link">Chi tiết &rarr;</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <div class="modal fade" id="modalArticleDetail" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content rounded-4 border-0 shadow-lg" style="background-color: #FFFDF9;">
                <div class="modal-header border-0 pb-0 pt-4 px-4">
                    <div>
                        <span id="modalArtCat" class="badge px-3 py-1 rounded-pill mb-2" style="background-color: #FBEEE3; color: #7A3B3B; font-size: 11.5px;"></span>
                        <h4 id="modalArtTitle" class="serif-title mb-1" style="color: #2A1B14; font-size: 24px;"></h4>
                        <small id="modalArtViews" class="text-muted" style="font-size: 12.5px;"></small>
                    </div>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body p-4">
                    <img id="modalArtImg" src="" alt="" class="article-modal-img mb-4" />
                    <div id="modalArtSummary" class="pb-3 mb-4" style="border-bottom: 1px solid #EAE0D5; color: #5C4A42; font-size: 15.5px; line-height: 1.75; font-style: italic;"></div>
                    <div id="modalArtContent" class="article-modal-body-text"></div>
                </div>
                <div class="modal-footer border-0 pt-0 pb-4 px-4">
                    <button type="button" class="btn btn-dark px-4 py-2 rounded-pill" data-bs-dismiss="modal" style="background-color: #872F35; border: none; font-size: 13.5px;">
                        Đóng bài viết
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script>
        // @ts-nocheck
        function openArticleModal(cardEl) {
            if (!cardEl) return;

            var articleId = Number(cardEl.getAttribute('data-id')) || 0;
            var imgEl = cardEl.querySelector('img');
            var catEl = cardEl.querySelector('.article-cat');
            var titleEl = cardEl.querySelector('.article-title');
            var summaryEl = cardEl.querySelector('.article-summary');
            var fullContentEl = cardEl.querySelector('.article-full-content');
            var viewsEl = cardEl.querySelector('.article-views');

            var title = titleEl ? titleEl.textContent.trim() : '';
            var cat = catEl ? catEl.textContent.trim() : 'Cẩm nang hoa tươi';
            var summary = summaryEl ? summaryEl.textContent.trim() : '';
            var fullContent = fullContentEl ? fullContentEl.innerHTML.trim() : '';
            var viewsHtml = viewsEl ? viewsEl.innerHTML.trim() : '';
            var imgSrc = imgEl ? imgEl.getAttribute('src') : '';

            document.getElementById('modalArtTitle').textContent = title;
            document.getElementById('modalArtCat').textContent = cat;
            document.getElementById('modalArtViews').innerHTML = viewsHtml + ' • HAUTE Botanical Journal';
            document.getElementById('modalArtSummary').textContent = summary;

            var modalImg = document.getElementById('modalArtImg');
            if (imgSrc) {
                modalImg.src = imgSrc;
                modalImg.style.display = 'block';
            } else {
                modalImg.style.display = 'none';
            }

            if (fullContent) {
                document.getElementById('modalArtContent').innerHTML = fullContent;
            } else {
                document.getElementById('modalArtContent').innerHTML =
                    '<p><strong>1. Chuẩn bị trước khi thực hiện:</strong><br/>Chọn những cành hoa còn tươi khỏe, cánh hoa cứng cáp, không bị dập nát hoặc úa nước. Tuốt sạch lá ở phần thân dưới để tránh ẩm mốc.</p>' +
                    '<p><strong>2. Các bước thực hiện chi tiết:</strong><br/>' + summary + ' Hãy đặt hoa ở nơi thoáng khí, tránh ánh nắng trực tiếp và độ ẩm quá cao để giữ trọn vẹn form dáng cũng như sắc màu tự nhiên của từng cánh hoa.</p>' +
                    '<p><strong>3. Mẹo nhỏ từ nghệ nhân HAUTE:</strong><br/>Kiểm tra định kỳ mỗi 2–3 ngày để loại bỏ lá héo sớm, giúp tác phẩm hoa của bạn luôn giữ được vẻ đẹp thanh tao và bền bỉ theo thời gian.</p>';
            }

            var modal = new bootstrap.Modal(document.getElementById('modalArticleDetail'));
            modal.show();

            if (articleId > 0) {
        fetch('<%= ResolveUrl("~/CareTips.aspx/TangLuotXem") %>', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json; charset=utf-8' },
            body: JSON.stringify({ maBaiViet: articleId })
        })
            .then(function (res) { return res.json(); })
            .then(function (data) {
                var newViews = data && typeof data.d === 'number' ? data.d : -1;
                if (newViews > 0) {
                    var eyeSvg = '<svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#777777" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" style="vertical-align: -3px; margin-right: 4px;"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg>';
                    if (viewsEl) viewsEl.innerHTML = eyeSvg + newViews + ' lượt đọc';
                    document.getElementById('modalArtViews').innerHTML = eyeSvg + newViews + ' lượt đọc • HAUTE Botanical Journal';
                }
            })
            .catch(function () { });
    }
}
</script>
</asp:Content>