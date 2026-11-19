<%@ Page Title="Mẹo & Cẩm Nang Chăm Sóc Hoa Tươi | HuynhTram Flowers" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="CareTips.aspx.cs" Inherits="HuynhTramFlowers.CareTips" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- HERO HEADER -->
    <section class="py-5" style="background: linear-gradient(135deg, #FFFBF7 0%, #F3F3E4 100%); border-bottom: 1px solid #EFE8E1;">
        <div class="container text-center py-4">
            <span class="badge-botanical mb-3 d-inline-block">BOTANICAL CARE RITUALS</span>
            <h1 class="serif-title mb-3" style="color: #7A3B3B; font-size: 38px;">Nghệ Thuật Dưỡng Hoa - Giữ Trọn Hương Sắc</h1>
            <p class="mx-auto text-muted" style="max-width: 650px; font-size: 15px; line-height: 1.8;">
                Một bó hoa tươi không chỉ mang đến niềm vui lúc trao nhận, mà còn là người bạn đồng hành dịu dàng trong không gian sống. 
                Hãy cùng nghệ nhân HuynhTram thực hiện các bước dưỡng hoa đơn giản để hoa nở bền đẹp đến 7-10 ngày.
            </p>
        </div>
    </section>

    <!-- 3 BƯỚC CỐT LÕI -->
    <section class="py-5">
        <div class="container">
            <div class="text-center mb-5">
                <span class="badge-botanical mb-2">3 BƯỚC ĐƠN GIẢN</span>
                <h2 class="serif-title" style="color: #7A3B3B;">Nghi Thức Đón Hoa Về Nhà</h2>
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
                        <h4 class="serif-title mb-3" style="color: #2A1B14; font-size: 20px;">2. Nước Mát & Sạch</h4>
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

    <!-- CÔNG THỨC PHA NƯỚC DƯỠNG HOA TẠI NHÀ -->
    <section class="py-5" style="background-color: #FFFDF9;">
        <div class="container">
            <div class="p-4 p-md-5 rounded-4 border" style="background: #FFFFFF; border-color: #EFE8E1 !important;">
                <div class="row align-items-center g-4">
                    <div class="col-lg-6">
                        <span class="badge-botanical mb-2">BÍ QUYẾT NGHỆ NHÂN</span>
                        <h2 class="serif-title mb-3" style="color: #7A3B3B;">Công Thức Dưỡng Hoa Tự Nhiên Tại Nhà</h2>
                        <p class="text-muted mb-4" style="font-size: 14.5px; line-height: 1.8;">
                            Nếu không có sẵn gói bột dưỡng hoa chuyên dụng FloraLife kèm theo của HuynhTram Flowers, 
                            bạn có thể dễ dàng tự pha chế dung dịch dưỡng hoa cực kỳ hiệu quả từ những nguyên liệu có sẵn trong căn bếp:
                        </p>
                        <div class="p-3 rounded-3 mb-3" style="background-color: #FAF4EF; border-left: 4px solid #D1B073;">
                            <strong style="color: #2A1B14; font-size: 15px;">🌟 Công thức 1: Tỉ lệ vàng 3 thành phần</strong>
                            <p class="mb-0 mt-1" style="font-size: 13.5px; color: #5C4A42;">
                                1 Lít nước sạch + 1 thìa đường trắng (cung cấp đường glucose nuôi cánh) + 1 thìa nước cốt chanh tươi (cân bằng độ pH) + 2 giọt nước rửa chén hoặc giấm (diệt khuẩn).
                            </p>
                        </div>
                        <div class="p-3 rounded-3" style="background-color: #F8F9FA; border-left: 4px solid #8E9AAF;">
                            <strong style="color: #2A1B14; font-size: 15px;">🌟 Công thức 2: Nước ngọt có ga trong suốt</strong>
                            <p class="mb-0 mt-1" style="font-size: 13.5px; color: #5C4A42;">
                                Pha 1/4 lon nước ngọt Sprite hoặc 7Up vào 3/4 bình nước sạch. Độ ngọt và tính axit nhẹ trong soda giúp hoa nở căng tràn sức sống.
                            </p>
                        </div>
                    </div>
                    <div class="col-lg-6 text-center">
                        <img src='<%= ResolveUrl("~/Content/images/hoa4.jpg") %>' alt="Flower Care" class="img-fluid rounded-4 shadow-sm" style="max-height: 380px; object-fit: cover;" />
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CẨM NANG CHI TIẾT TỪNG LOÀI HOA -->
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
                            <div class="card h-100 border-0 shadow-sm rounded-4 overflow-hidden" style="background: #FFFFFF;">
                                <div style="height: 200px; overflow: hidden;">
                                    <img src='<%# ResolveUrl(Eval("HinhAnh").ToString()) %>' class="w-100 h-100" style="object-fit: cover;" alt='<%# Eval("TieuDe") %>' />
                                </div>
                                <div class="card-body p-4 d-flex flex-column">
                                    <span class="badge px-3 py-1 rounded-pill mb-2 align-self-start" style="background-color: #FBEEE3; color: #7A3B3B; font-size: 11px;">
                                        <%# Eval("TenLoaiHoa") %>
                                    </span>
                                    <h5 class="serif-title mb-2" style="color: #2A1B14; font-size: 18px;">
                                        <%# Eval("TieuDe") %>
                                    </h5>
                                    <p class="text-muted flex-grow-1" style="font-size: 13.5px; line-height: 1.6;">
                                        <%# Eval("TomTat") %>
                                    </p>
                                    <div class="pt-3 border-top d-flex justify-content-between align-items-center" style="font-size: 12px; color: #8F7F77;">
                                        <span>👁 <%# Eval("LuotXem") %> lượt đọc</span>
                                        <span class="text-primary fw-bold">Chi tiết &rarr;</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>
</asp:Content>
