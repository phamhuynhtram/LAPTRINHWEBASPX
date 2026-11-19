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
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Breadcrumb -->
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

    <!-- Detail Section -->
    <section class="py-5">
        <div class="container">
            <div class="row g-5">
                <!-- Left: Gallery -->
                <div class="col-12 col-lg-6">
                    <div class="sticky-top" style="top: 100px; z-index: 10;">
                        <div class="position-relative mb-3">
                            <img id="imgMainGallery" src='<%= ResolveUrl(CurrentBoHoa.HinhAnhChinh) %>' alt='<%= CurrentBoHoa.TenBoHoa %>' class="gallery-main-img" />
                            <% if (!string.IsNullOrEmpty(CurrentBoHoa.Nhan)) { %>
                                <span class="badge-tag-left"><%= CurrentBoHoa.Nhan.ToUpper() %></span>
                            <% } %>
                            <span class="badge-tag-right">GIAO HỎA TỐC 2 GIỜ</span>
                        </div>

                        <!-- Thumbnails -->
                        <div class="d-flex gap-2">
                            <img src='<%= ResolveUrl(CurrentBoHoa.HinhAnhChinh) %>' class="gallery-thumb active" onclick="switchImage(this)" alt="Thumb" />
                            <asp:Repeater ID="rptGalleryThumbs" runat="server">
                                <ItemTemplate>
                                    <img src='<%# ResolveUrl(Container.DataItem.ToString()) %>' class="gallery-thumb" onclick="switchImage(this)" alt="Thumb" />
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>

                <!-- Right: Product Info & Actions -->
                <div class="col-12 col-lg-6">
                    <span class="text-uppercase" style="font-size: 12px; font-weight: bold; letter-spacing: 2px; color: #8F634E;">
                        <%= CurrentBoHoa.TenDanhMuc %>
                    </span>
                    <h1 class="serif-title my-2" style="font-size: 2.5rem; color: #2A1B14;">
                        <%= CurrentBoHoa.TenBoHoa %>
                    </h1>

                    <!-- Rating Stars & Sold count -->
                    <div class="d-flex align-items-center gap-3 mb-3">
                        <div style="color: #C9A961; font-size: 16px;">★★★★★</div>
                        <span style="font-size: 13px; color: #6E5A52;">5.0 (48 đánh giá hài lòng)</span>
                        <span style="color: #D1B073;">•</span>
                        <span style="font-size: 13px; color: #6E5A52;">Đã bán: <strong><%= CurrentBoHoa.SoLuotBan %></strong> bó</span>
                    </div>

                    <!-- Price Block -->
                    <div class="p-3 rounded-3 mb-4 d-flex align-items-baseline gap-3" style="background-color: #F8F5F0; border: 1px solid #EDE5DD;">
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

                    <!-- Short Description -->
                    <div style="font-size: 15px; color: #4D3D37; line-height: 1.8;" class="mb-4">
                        <%= CurrentBoHoa.MoTaNgan %>
                    </div>

                    <!-- DANH SÁCH CÁC LOÀI HOA TRONG BÓ (N-N) -->
                    <div class="flower-meaning-card">
                        <div class="d-flex align-items-center justify-content-between mb-2">
                            <span class="serif-title fw-bold" style="font-size: 17px; color: #7A3B3B;">
                                🌸 Cấu Thành & Ý Nghĩa Loài Hoa Trong Bó
                            </span>
                            <span class="badge" style="background-color: #F3F1EB; color: #544539; font-size: 11px;">
                                Độc bản cắm tay
                            </span>
                        </div>
                        <p style="font-size: 12.5px; color: #6E5A52; margin-bottom: 12px;">
                            Mỗi bông hoa được Florist HuynhTram tuyển chọn kỹ càng, phối hợp hài hòa cả về màu sắc lẫn thông điệp:
                        </p>

                        <div class="stems-list">
                            <asp:Repeater ID="rptStems" runat="server">
                                <ItemTemplate>
                                    <div class="stem-item">
                                        <div>
                                            <div class="fw-bold" style="font-size: 14px; color: #2A1B14;">
                                                <%# Eval("TenLoaiHoa") %> 
                                                <span class="badge bg-light text-dark border ms-1" style="font-size: 10px;"><%# Eval("VaiTroHoa") %></span>
                                            </div>
                                            <div style="font-size: 12px; color: #7A3B3B; font-style: italic;">
                                                Ý nghĩa: <%# Eval("YNghia") %>
                                            </div>
                                        </div>
                                        <div class="text-end" style="min-width: 80px;">
                                            <span class="fw-bold" style="color: #2A1B14; font-size: 14px;"><%# Eval("SoLuongCanh") %> cành</span>
                                            <div style="font-size: 11px; color: #8F7F77;"><%# Eval("MauSacChinh") %></div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>

                    <!-- Thông số nhanh -->
                    <div class="row g-2 mt-3 text-center" style="font-size: 12.5px;">
                        <div class="col-4 p-2 bg-white rounded border">
                            <div class="text-muted">Kích thước:</div>
                            <strong style="color: #2A1B14;"><%= CurrentBoHoa.KichThuoc %></strong>
                        </div>
                        <div class="col-4 p-2 bg-white rounded border">
                            <div class="text-muted">Dịp phù hợp:</div>
                            <strong style="color: #2A1B14;"><%= CurrentBoHoa.DipPhuHop %></strong>
                        </div>
                        <div class="col-4 p-2 bg-white rounded border">
                            <div class="text-muted">Độ bền tươi:</div>
                            <strong style="color: #2A1B14;">5 - 7 ngày tươi sắc</strong>
                        </div>
                    </div>

                    <!-- Lời nhắn thiệp viết tay -->
                    <div class="card-message-box">
                        <div class="fw-bold mb-1" style="font-size: 13.5px; color: #7A3B3B;">
                            ✍️ Lời Nhắn Gửi Viết Lên Thiệp (Miễn phí):
                        </div>
                        <small class="text-muted d-block mb-2">HuynhTram sẽ nắn nót viết tay thông điệp này lên phong thư nến thơm gửi kèm hoa:</small>
                        <asp:TextBox ID="txtCardMessage" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" placeholder="Nhập lời chúc yêu thương của bạn tại đây..."></asp:TextBox>
                    </div>

                    <!-- Quantity & Action Buttons -->
                    <div class="d-flex align-items-center gap-3 mt-4">
                        <div class="d-flex align-items-center border rounded-3 p-1" style="background-color: #FFFFFF;">
                            <button type="button" class="btn btn-sm" onclick="changeQty(-1)">-</button>
                            <asp:TextBox ID="txtQuantity" runat="server" Text="1" CssClass="form-control form-control-sm text-center border-0 fw-bold" style="width: 45px;"></asp:TextBox>
                            <button type="button" class="btn btn-sm" onclick="changeQty(1)">+</button>
                        </div>

                        <asp:Button ID="btnAddToCart" runat="server" Text="🛒 Thêm Vào Giỏ" CssClass="btn btn-outline-dark px-4 py-2 flex-grow-1" style="border-radius: 12px; font-weight: 600; border-color: #872F35; color: #872F35;" OnClick="btnAddToCart_Click" />

                        <asp:Button ID="btnBuyNow" runat="server" Text="ĐẶT HOA NGAY" CssClass="btn btn-dark px-4 py-2 flex-grow-1" style="border-radius: 12px; font-weight: 600; background-color: #872F35; border: none;" OnClick="btnBuyNow_Click" />
                    </div>

                    <!-- Guarantees -->
                    <div class="mt-4 pt-3 border-top" style="font-size: 13px; color: #6E5A52;">
                        <div class="row gy-2">
                            <div class="col-6">✓ Hoa tươi tuyển chọn cắt cành mỗi sáng</div>
                            <div class="col-6">✓ Chụp ảnh hoa thực tế trước khi giao</div>
                            <div class="col-6">✓ Tặng kèm thiệp nến & gói dưỡng hoa</div>
                            <div class="col-6">✓ Giao hỏa tốc 2 giờ nội ô Cao Lãnh</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Full Poetic Story & Care Tabs -->
            <div class="mt-5 pt-4">
                <ul class="nav nav-tabs border-bottom" id="flowerDetailTabs">
                    <li class="nav-item">
                        <button class="nav-link active fw-bold py-3" data-bs-toggle="tab" data-bs-target="#tabStory" style="color: #7A3B3B;">
                            📖 Vần Thơ & Câu Chuyện Của Bó Hoa
                        </button>
                    </li>
                    <li class="nav-item">
                        <button class="nav-link fw-bold py-3 text-muted" data-bs-toggle="tab" data-bs-target="#tabCare">
                            🌿 Hướng Dẫn Chăm Sóc Riêng
                        </button>
                    </li>
                </ul>

                <div class="tab-content bg-white p-4 rounded-bottom border border-top-0 shadow-sm">
                    <div class="tab-pane fade show active" id="tabStory">
                        <h4 class="serif-title mb-3" style="color: #2A1B14;">Ý Nghĩa Thơ Mộng - Garden of Poetry</h4>
                        <div style="font-size: 15px; color: #493C37; line-height: 1.9; white-space: pre-line;">
                            <%= CurrentBoHoa.YNghiaTongThe %>
                        </div>
                        <hr class="my-4" />
                        <h5 class="fw-bold mb-2">Chi Tiết Tác Phẩm</h5>
                        <div style="font-size: 14.5px; color: #493C37; line-height: 1.8;">
                            <%= CurrentBoHoa.MoTaChiTiet %>
                        </div>
                    </div>

                    <div class="tab-pane fade" id="tabCare">
                        <h4 class="serif-title mb-3" style="color: #2A1B14;">Bí Quyết Giữ Hoa Luôn Tươi Thắm</h4>
                        <div style="font-size: 15px; color: #493C37; line-height: 1.9; white-space: pre-line;">
                            <%= CurrentBoHoa.HuongDanBaoQuan %>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Related Bouquets -->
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
        </div>
    </section>

    <script>
        function switchImage(thumb) {
            document.querySelectorAll('.gallery-thumb').forEach(t => t.classList.remove('active'));
            thumb.classList.add('active');
            document.getElementById('imgMainGallery').src = thumb.src;
        }

        function changeQty(delta) {
            var input = document.getElementById('<%= txtQuantity.ClientID %>');
            var val = parseInt(input.value) || 1;
            val += delta;
            if (val < 1) val = 1;
            if (val > 50) val = 50;
            input.value = val;
        }
    </script>
</asp:Content>
