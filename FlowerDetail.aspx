<%@ Page Title="Chi Tiết Bó Hoa" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="FlowerDetail.aspx.cs" Inherits="HuynhTramFlowers.FlowerDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .gallery-main-img {
            width: 100%;
            height: 520px;
            object-fit: cover;
            border-radius: 24px;
            box-shadow: 0 10px 30px rgba(42, 27, 20, 0.08);
            border: 1px solid #ECE5DE;
            transition: transform 0.3s ease;
        }
        .gallery-badges-wrap {
            position: absolute;
            top: 16px;
            left: 16px;
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 8px;
            z-index: 5;
        }
        .gallery-badges-wrap .badge-tag-left,
        .gallery-badges-wrap .badge-tag-right {
            position: static !important;
            margin: 0 !important;
        }
        .gallery-thumb {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 14px;
            border: 2px solid transparent;
            cursor: pointer;
            transition: all 0.25s ease;
        }
        .gallery-thumb:hover, .gallery-thumb.active {
            border-color: #872F35;
            transform: translateY(-3px);
        }
        .flower-meaning-card {
            background-color: #FFFFF8;
            border: 1px solid #F0EBCE;
            border-radius: 16px;
            padding: 20px;
            margin-top: 24px;
        }
        .stem-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px dashed #E5DCCF;
        }
        .stem-item:last-child {
            border-bottom: none;
        }
        .card-message-box {
            background-color: #FFFDF9;
            border: 1px dashed #C9A961;
            border-radius: 14px;
            padding: 16px;
            margin-top: 20px;
        }
        .detail-row-item {
            padding: 16px 0;
            border-bottom: 1px solid #F2EBE3;
        }
        .detail-row-item:first-child {
            padding-top: 4px;
        }
        .detail-row-item:last-child {
            padding-bottom: 4px;
            border-bottom: none;
        }
        .detail-sec-label {
            font-size: 11.5px;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            color: #8F634E;
            margin-bottom: 6px;
        }
        .detail-sec-body {
            font-size: 14.5px;
            color: #3D312C;
            line-height: 1.75;
        }
        .purchase-actions-wrap {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-top: 24px;
        }
        .purchase-qty-box {
            display: inline-flex;
            align-items: center;
            border: 1px solid #DEE2E6;
            border-radius: 12px;
            padding: 4px;
            background-color: #FFFFFF;
            flex-shrink: 0;
        }
        .purchase-qty-box input[type="number"]::-webkit-inner-spin-button,
        .purchase-qty-box input[type="number"]::-webkit-outer-spin-button {
            -webkit-appearance: none;
            margin: 0;
        }
        .purchase-qty-box input[type="number"] {
            -moz-appearance: textfield;
        }
        .purchase-btn-cart,
        .purchase-btn-buy {
            border-radius: 12px !important;
            font-weight: 600 !important;
            white-space: nowrap !important;
            padding: 10px 18px !important;
        }
        @media (max-width: 575.98px) {
            .gallery-main-img {
                height: 340px;
                border-radius: 18px;
            }
            .gallery-thumb {
                width: 64px;
                height: 64px;
            }
            .purchase-actions-wrap {
                flex-wrap: wrap;
                gap: 10px;
            }
            .purchase-btn-cart {
                flex: 1 1 auto;
            }
            .purchase-btn-buy {
                flex: 0 0 100%;
                width: 100%;
                padding: 12px 18px !important;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-3" style="background-color: #FBF8F4; border-bottom: 1px solid #ECE5DE;">
        <div class="container">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-0" style="font-size: 13px;">
                    <li class="breadcrumb-item"><a href="<%= ResolveUrl("~/Default.aspx") %>">Trang chủ</a></li>
                    <li class="breadcrumb-item"><a href="<%= ResolveUrl("~/Flowers.aspx") %>">Bộ sưu tập hoa</a></li>
                    <li class="breadcrumb-item"><a href='<%= ResolveUrl("~/Flowers.aspx?cat=" + CurrentBoHoa.MaDanhMuc) %>'><asp:Literal ID="litBreadcrumbCat" runat="server"></asp:Literal></a></li>
                    <li class="breadcrumb-item active"><asp:Literal ID="litBreadcrumbName" runat="server"></asp:Literal></li>
                </ol>
            </nav>
        </div>
    </section>

    <section class="py-5">
        <div class="container">
            <div class="row g-5">
                <div class="col-12 col-lg-6">
                    <div class="sticky-top" style="top: 100px; z-index: 10;">
                        <div class="position-relative mb-3">
                            <img id="imgMainGallery" src='<%= ResolveUrl(CurrentBoHoa.HinhAnhChinh) %>' alt='<%= CurrentBoHoa.TenBoHoa %>' class="gallery-main-img" />
                            <div class="gallery-badges-wrap">
                                <% if (!string.IsNullOrEmpty(CurrentBoHoa.Nhan)) { %>
                                    <span class="badge-tag-left"><%= CurrentBoHoa.Nhan.ToUpper() %></span>
                                <% } %>
                                <span class="badge-tag-right">GIAO HỎA TỐC 2 GIỜ</span>
                            </div>
                        </div>

                        <div class="d-flex flex-wrap gap-2">
                            <img src='<%= ResolveUrl(CurrentBoHoa.HinhAnhChinh) %>' class="gallery-thumb active" onclick="switchImage(this)" alt='<%= CurrentBoHoa.TenBoHoa %>' title='<%= CurrentBoHoa.TenBoHoa %>' />

                            <asp:Repeater ID="rptFlowerThumbs" runat="server">
                                <ItemTemplate>
                                    <img src='<%# ResolveUrl(Eval("HinhAnh") == null || string.IsNullOrEmpty(Eval("HinhAnh").ToString()) ? "~/Content/images/rose.jpg" : Eval("HinhAnh").ToString()) %>'
                                         class="gallery-thumb"
                                         onclick="switchImage(this)"
                                         alt='<%# Eval("TenLoaiHoa") %>'
                                         title='<%# Eval("TenLoaiHoa") %>' />
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>

                <div class="col-12 col-lg-6">
                    <span class="text-uppercase" style="font-size: 12px; font-weight: bold; letter-spacing: 2px; color: #8F634E;">
                        <%= CurrentBoHoa.TenDanhMuc %>
                    </span>
                    <h1 class="serif-title my-2" style="font-size: 2.5rem; color: #2A1B14;">
                        <%= CurrentBoHoa.TenBoHoa %>
                    </h1>

                    <div class="d-flex flex-wrap align-items-center gap-2 gap-sm-3 mb-3">
                        <div style="color: #C9A961; font-size: 16px;">★★★★★</div>
                        <span style="font-size: 13px; color: #6E5A52;">5.0 (48 đánh giá hài lòng)</span>
                        <span style="color: #D1B073;">•</span>
                        <span style="font-size: 13px; color: #6E5A52;">Đã bán: <strong><%= CurrentBoHoa.SoLuotBan %></strong> bó</span>
                    </div>

                    <div class="p-3 rounded-3 mb-4 d-flex flex-wrap align-items-baseline gap-2 gap-sm-3" style="background-color: #F8F5F0; border: 1px solid #EDE5DD;">
                        <span class="serif-title" style="font-size: 2.2rem; color: #872F35; font-weight: 700;">
                            <%= string.Format("{0:#,##0} đ", CurrentBoHoa.GiaHienTai) %>
                        </span>
                        <% if (CurrentBoHoa.CoGiamGia) { %>
                            <span style="font-size: 1.2rem; text-decoration: line-through; color: #9A8A80;">
                                <%= string.Format("{0:#,##0} đ", CurrentBoHoa.GiaGoc) %>
                            </span>
                            <span class="badge bg-danger" style="font-size: 12px; border-radius: 8px;">
                                -<%= CurrentBoHoa.PhanTramGiamGia %>%
                            </span>
                        <% } %>
                    </div>

                    <div style="font-size: 15px; color: #4D3D37; line-height: 1.8;" class="mb-4">
                        <%= CurrentBoHoa.MoTaNgan %>
                    </div>

                    <div class="flower-meaning-card">
                        <div class="d-flex align-items-center justify-content-between mb-2">
                            <span class="serif-title fw-bold" style="font-size: 17px; color: #7A3B3B;">
                                Cấu Thành &amp; Ý Nghĩa Loài Hoa Trong Bó
                            </span>
                            <span class="badge" style="background-color: #F3F1EB; color: #544539; font-size: 11px;">
                                Độc bản cắm tay
                            </span>
                        </div>
                        <p style="font-size: 12.5px; color: #6E5A52; margin-bottom: 12px;">
                            Mỗi bông hoa được Florist HAUTE tuyển chọn kỹ càng, phối hợp hài hòa cả về màu sắc lẫn thông điệp:
                        </p>

                        <div class="stems-list">
                            <asp:Repeater ID="rptStems" runat="server">
                                <ItemTemplate>
                                    <div class="stem-item">
                                        <div class="pe-3">
                                            <div class="fw-bold" style="font-size: 14px; color: #2A1B14;">
                                                <%# Eval("TenLoaiHoa") %>
                                            </div>
                                            <div style="font-size: 12px; color: #7A3B3B; font-style: italic;">
                                                Ý nghĩa: <%# Eval("YNghia") %>
                                            </div>
                                        </div>
                                        <div class="text-end text-nowrap" style="min-width: 75px;">
                                            <span class="fw-bold" style="color: #2A1B14; font-size: 14px;"><%# Eval("SoLuongCanh") %> cành</span>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>

                    <div class="row g-2 mt-3 text-center" style="font-size: 12.5px;">
                        <div class="col-6">
                            <div class="p-2 bg-white rounded border h-100">
                                <div class="text-muted">Kích thước:</div>
                                <strong style="color: #2A1B14;"><%= CurrentBoHoa.KichThuoc %></strong>
                            </div>
                        </div>
                        <div class="col-6">
                            <div class="p-2 bg-white rounded border h-100">
                                <div class="text-muted">Dịp phù hợp:</div>
                                <strong style="color: #2A1B14;"><%= CurrentBoHoa.DipPhuHop %></strong>
                            </div>
                        </div>
                    </div>

                    <div class="card-message-box">
                        <div class="fw-bold mb-1" style="font-size: 13.5px; color: #7A3B3B;">
                            Lời Nhắn Gửi Viết Lên Thiệp (Miễn phí):
                        </div>
                        <small class="text-muted d-block mb-2">HAUTE sẽ nắn nót viết tay thông điệp này lên phong thư nến thơm gửi kèm hoa:</small>
                        <asp:TextBox ID="txtCardMessage" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" placeholder="Nhập lời chúc yêu thương của bạn tại đây..."></asp:TextBox>
                    </div>

                    <div class="purchase-actions-wrap">
                        <div class="purchase-qty-box">
                            <button type="button" class="btn btn-sm" onclick="changeQty(-1)">-</button>
                            <asp:TextBox ID="txtQuantity" runat="server" Text="1" type="number" min="1" max="10" oninput="enforceQtyLimit(this, false)" onchange="enforceQtyLimit(this, true)" CssClass="form-control form-control-sm text-center border-0 fw-bold" style="width: 42px;"></asp:TextBox>
                            <button type="button" class="btn btn-sm" onclick="changeQty(1)">+</button>
                        </div>

                        <asp:LinkButton ID="btnAddToCart" runat="server" CssClass="btn btn-outline-dark flex-grow-1 d-inline-flex align-items-center justify-content-center gap-2 text-decoration-none purchase-btn-cart" style="border-color: #872F35; color: #872F35;" OnClientClick="markNextDayOrder();" OnClick="btnAddToCart_Click">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" fill="currentColor" viewBox="0 0 16 16" style="flex-shrink: 0;">
                                <path d="M0 1.5A.5.5 0 0 1 .5 1H2a.5.5 0 0 1 .485.379L2.89 3H14.5a.5.5 0 0 1 .491.592l-1.5 8A.5.5 0 0 1 13 12H4a.5.5 0 0 1-.491-.408L2.01 3.607 1.61 2H.5a.5.5 0 0 1-.5-.5zM3.102 4l1.313 7h8.17l1.313-7H3.102zM5 12a2 2 0 1 0 0 4 2 2 0 0 0 0-4zm7 0a2 2 0 1 0 0 4 2 2 0 0 0 0-4zm-7 1a1 1 0 1 1 0 2 1 1 0 0 1 0-2zm7 0a1 1 0 1 1 0 2 1 1 0 0 1 0-2z"/>
                            </svg>
                            <span>Thêm Vào Giỏ</span>
                        </asp:LinkButton>

                        <asp:Button ID="btnBuyNow" runat="server" Text="ĐẶT HOA NGAY" CssClass="btn btn-dark flex-grow-1 purchase-btn-buy" style="background-color: #872F35; border: none;" OnClientClick="markNextDayOrder();" OnClick="btnBuyNow_Click" />
                    </div>

                    <div class="mt-4 pt-3 border-top" style="font-size: 13px; color: #6E5A52;">
                        <div class="row gy-2">
                            <div class="col-12 col-sm-6">✓ Hoa tươi tuyển chọn cắt cành mỗi sáng</div>
                            <div class="col-12 col-sm-6">✓ Chụp ảnh hoa thực tế trước khi giao</div>
                            <div class="col-12 col-sm-6">✓ Tặng kèm thiệp nến &amp; gói dưỡng hoa</div>
                            <div class="col-12 col-sm-6">✓ Giao hỏa tốc 2 giờ nội ô Cao Lãnh</div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="mt-5 pt-3">
                <div class="bg-white p-4 p-md-5" style="border-radius: 22px; border: 1px solid #EAE0D5;">
                    <div class="d-flex flex-wrap justify-content-between align-items-center pb-3 mb-3" style="border-bottom: 1px solid #EFE7DE;">
                        <div>
                            <span class="text-uppercase d-block mb-1" style="font-size: 11px; font-weight: 700; letter-spacing: 2px; color: #9C7228;">
                                GARDEN OF POETRY
                            </span>
                            <h3 class="serif-title mb-0" style="color: #7A3B3B; font-size: 1.6rem;">
                                Ý Nghĩa &amp; Chi Tiết Của Bó Hoa
                            </h3>
                        </div>
                        <span class="text-uppercase" style="font-size: 11px; letter-spacing: 1.5px; color: #8F7F77; font-weight: 600;">
                            HAUTE Atelier
                        </span>
                    </div>

                    <div>
                        <div class="detail-row-item">
                            <div class="detail-sec-label">Ý Nghĩa Bó Hoa</div>
                            <div class="detail-sec-body">
                                <%= CurrentBoHoa.YNghiaTongThe != null ? CurrentBoHoa.YNghiaTongThe.Trim() : "" %>
                            </div>
                        </div>

                        <div class="detail-row-item">
                            <div class="detail-sec-label">Chi Tiết Tác Phẩm</div>
                            <div class="detail-sec-body">
                                <%= CurrentBoHoa.MoTaChiTiet != null ? CurrentBoHoa.MoTaChiTiet.Trim() : "" %>
                            </div>
                        </div>

                        <div class="detail-row-item">
                            <div class="detail-sec-label">Hướng Dẫn Bảo Quản Riêng</div>
                            <div class="detail-sec-body">
                                <%= !string.IsNullOrWhiteSpace(CurrentBoHoa.HuongDanBaoQuan) ? CurrentBoHoa.HuongDanBaoQuan.Trim() : "Giữ hoa nơi thoáng mát, tránh ánh nắng trực tiếp và thay nước sạch mỗi ngày." %>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <% if (rptRelated.Items.Count > 0) { %>
                <div class="mt-5 pt-5">
                    <h3 class="serif-title text-center mb-4" style="font-size: 2rem;">Bó Hoa Cùng Phong Cách</h3>
                    <div class="row g-4 justify-content-center">
                        <asp:Repeater ID="rptRelated" runat="server">
                            <ItemTemplate>
                                <div class="col-12 col-sm-6 col-md-3">
                                    <div class="flower-card">
                                        <div class="flower-card-thumb">
                                            <span class="badge-tag-left"><%# Eval("Nhan") %></span>
                                            <a href='<%# ResolveUrl("~/FlowerDetail.aspx?id=" + Eval("MaBoHoa")) %>'>
                                                <img src='<%# ResolveUrl(Eval("HinhAnhChinh").ToString()) %>' alt='<%# Eval("TenBoHoa") %>' loading="lazy" />
                                            </a>
                                        </div>
                                        <div class="flower-card-body">
                                            <h3 class="flower-card-title" style="font-size: 17px;">
                                                <a href='<%# ResolveUrl("~/FlowerDetail.aspx?id=" + Eval("MaBoHoa")) %>'><%# Eval("TenBoHoa") %></a>
                                            </h3>
                                            <div class="flower-card-price" style="font-size: 16px;">
                                                <%# string.Format("{0:#,##0} đ", Eval("GiaHienTai")) %>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            <% } %>
        </div>
    </section>

    <script>
        // @ts-nocheck
        function switchImage(thumb) {
            document.querySelectorAll('.gallery-thumb').forEach(function (t) { t.classList.remove('active'); });
            thumb.classList.add('active');
            document.getElementById('imgMainGallery').src = thumb.src;
        }

        function changeQty(delta) {
            var input = document.getElementById('<%= txtQuantity.ClientID %>');
            var val = parseInt(input.value, 10) || 1;
            if (delta > 0 && val >= 10) {
                input.value = 10;
                if (typeof showToast === 'function') {
                    showToast('Số lượng tối đa cho mỗi bó hoa là 10 bó.', true);
                }
                return;
            }
            val += delta;
            if (val < 1) val = 1;
            if (val > 10) {
                val = 10;
                if (typeof showToast === 'function') {
                    showToast('Số lượng tối đa cho mỗi bó hoa là 10 bó.', true);
                }
            }
            input.value = val;
        }

        function enforceQtyLimit(input, normalizeMin) {
            if (!input) return;
            var raw = (input.value || '').trim();
            if (raw === '') {
                if (normalizeMin) input.value = 1;
                return;
            }
            var val = parseInt(raw, 10);
            if (isNaN(val) || val < 1) {
                if (normalizeMin) input.value = 1;
                return;
            }
            if (val > 10) {
                input.value = 10;
                if (typeof showToast === 'function') {
                    showToast('Số lượng tối đa cho mỗi bó hoa là 10 bó.', true);
                }
            }
        }

        function markNextDayOrder() {
    var nhan = '<%= (CurrentBoHoa != null && CurrentBoHoa.Nhan != null ? CurrentBoHoa.Nhan : "").ToLower() %>';
    var isNextDay = nhan.indexOf('nextday') !== -1 || nhan.indexOf('next day') !== -1;
    if (isNextDay) {
        sessionStorage.setItem('haute_nextday_order', '1');
    } else {
        sessionStorage.removeItem('haute_nextday_order');
    }
}
</script>
</asp:Content>