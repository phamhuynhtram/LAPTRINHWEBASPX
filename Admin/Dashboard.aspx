<%@ Page Title="Tổng Quan Dashboard" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="HuynhTramFlowers.Admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
    <style>
        .lux-stat-card {
            background-color: #FFFFFF;
            border-radius: 14px;
            padding: 14px 16px;
            border: 1px solid #EAE0D5;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.03);
            height: 100%;
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
            transition: transform 0.25s ease, box-shadow 0.25s ease, border-color 0.25s ease;
        }
        .lux-stat-card:hover {
            transform: translateY(-2px);
            border-color: #D8C8B8;
            box-shadow: 0 8px 22px rgba(42, 27, 20, 0.06);
        }
        .lux-stat-label {
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 1px;
            text-transform: uppercase;
            color: #8C7A6B;
            margin-bottom: 6px;
            white-space: nowrap;
        }
        .lux-stat-val {
            font-family: 'Be Vietnam Pro', sans-serif;
            font-size: 20px;
            font-weight: 700;
            font-style: normal;
            color: #2A1B14;
            line-height: 1.2;
            min-height: 24px;
            display: flex;
            align-items: baseline;
            gap: 4px;
            white-space: nowrap;
        }
        .lux-stat-sub {
            font-size: 11px;
            line-height: 1.35;
            color: #9A8A7C;
            margin-top: 8px;
            padding-top: 7px;
            border-top: 1px dashed #EAE0D5;
            min-height: 0;
        }
        .lux-section-title {
            font-family: 'Be Vietnam Pro', sans-serif;
            font-size: 17px;
            font-weight: 700;
            font-style: normal;
            color: #2A1B14;
        }
        .lux-rank-num {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            border: 1px solid #C9A961;
            color: #872F35;
            font-size: 11px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .lux-cat-progress {
            height: 6px;
            background-color: #F4EFE9;
            border-radius: 99px;
            overflow: hidden;
            margin-top: 8px;
        }
        .lux-cat-progress-bar {
            height: 100%;
            border-radius: 99px;
            background: linear-gradient(90deg, #872F35 0%, #C9A961 100%);
        }
        .lux-cat-pct-pill {
            font-size: 11px;
            font-weight: 700;
            color: #8A6824;
            background-color: #FAF6EE;
            border: 1px solid #DFCCA4;
            padding: 1px 8px;
            border-radius: 6px;
        }
        .dashboard-toolbar {
            background-color: #FFFFFF;
            border: 1px solid #EAE0D5;
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 18px;
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
        }
        .period-filter-group {
            display: inline-flex !important;
            align-items: center !important;
            background-color: #FAF6F0 !important;
            border: 1px solid #E5D9C8 !important;
            border-radius: 6px !important;
            padding: 2px !important;
            gap: 2px !important;
        }
        .period-btn {
            border: 1px solid transparent !important;
            background: transparent !important;
            color: #6E5D50 !important;
            font-size: 11px !important;
            font-weight: 600 !important;
            padding: 2px 8px !important;
            border-radius: 4px !important;
            text-decoration: none !important;
            line-height: 1.25 !important;
            min-height: 0 !important;
            height: auto !important;
            transition: all 0.2s ease;
        }
        .period-btn:hover {
            color: #872F35 !important;
            background-color: #F3ECE2 !important;
        }
        .period-btn.active {
            background-color: #872F35 !important;
            border-color: #872F35 !important;
            color: #FFFFFF !important;
        }
        .btn-export-pdf {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 12px;
            border-radius: 7px;
            border: 1px solid #C9A961;
            background-color: #FFFDF9;
            color: #7A3B3B;
            font-size: 11.5px;
            font-weight: 600;
            line-height: 1.35;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .btn-export-pdf:hover {
            background-color: #872F35;
            border-color: #872F35;
            color: #FFFFFF;
        }
        .dashboard-chart-wrap {
            height: 310px;
        }
        .doughnut-chart-wrap {
            height: 230px;
            position: relative;
        }
        .status-legend-list {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 8px 12px;
            margin-top: 14px;
            padding-top: 12px;
            border-top: 1px dashed #EAE0D5;
            font-size: 12px;
        }
        .status-legend-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            color: #5E4D48;
        }
        .status-dot {
            width: 9px;
            height: 9px;
            border-radius: 2px;
            display: inline-block;
            margin-right: 7px;
            flex-shrink: 0;
            vertical-align: middle;
        }
        .dashboard-orders-table {
            width: 100%;
            margin-bottom: 0;
            font-size: 12.5px;
        }
        .dashboard-orders-table th {
            font-size: 11.5px;
            font-weight: 600;
            padding: 10px 8px !important;
            white-space: nowrap;
        }
        .dashboard-orders-table td {
            padding: 10px 8px !important;
            line-height: 1.35;
        }
        .dashboard-orders-table .act-btn {
            width: 30px !important;
            height: 30px !important;
            padding: 0 !important;
        }
        .dashboard-orders-table .act-btn svg {
            width: 13px !important;
            height: 13px !important;
        }
        .act-btn {
            background-color: transparent !important;
        }
        .act-btn.act-view {
            color: #8A6A2F !important;
            border-color: #DFCCA4 !important;
        }
        .act-btn.act-view:hover {
            background-color: #C9A961 !important;
            border-color: #C9A961 !important;
            color: #FFFFFF !important;
            box-shadow: 0 6px 14px rgba(201, 169, 97, 0.30);
        }
        .lux-status {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 96px !important;
            height: 20px !important;
            padding: 0 8px !important;
            border-radius: 4px !important;
            font-size: 9px !important;
            font-weight: 600 !important;
            letter-spacing: 0.35px !important;
            text-transform: uppercase !important;
            line-height: 1 !important;
            box-sizing: border-box !important;
        }
        .lux-status::before {
            display: none !important;
            content: none !important;
        }
        .lux-status.badge-success {
            background-color: #FAF6EE !important;
            color: #8A6824 !important;
            border: 1px solid #DFCCA4 !important;
        }
        .lux-status.badge-danger {
            background-color: #FAF1F1 !important;
            color: #872F35 !important;
            border: 1px solid #DFB8BB !important;
        }
        .lux-status.badge-warning {
            background-color: #FDF6EA !important;
            color: #9A6A12 !important;
            border: 1px solid #E5CFA0 !important;
        }
        .lux-status.badge-info,
        .lux-status.badge-primary,
        .lux-status.badge-secondary {
            background-color: #F7F3EC !important;
            color: #5E4D48 !important;
            border: 1px solid #D8CBB8 !important;
        }
        .pdf-offscreen-wrapper {
            position: fixed;
            left: 0;
            top: 0;
            width: 695px;
            background: #FFFFFF;
            opacity: 0;
            visibility: hidden;
            pointer-events: none;
            z-index: -9999;
        }
        #printableReportArea {
            width: 695px;
            max-width: 695px;
            box-sizing: border-box;
            background: #FFFFFF;
            color: #2A1B14;
            font-family: 'Be Vietnam Pro', sans-serif;
            padding: 4px 2px;
        }
        #printableReportArea *,
        #printableReportArea *::before,
        #printableReportArea *::after {
            box-sizing: border-box;
        }
        #printableReportArea table.pdf-data-table {
            width: 100%;
            table-layout: fixed;
            border-collapse: collapse;
            font-size: 11px;
        }
        #printableReportArea table.pdf-data-table th,
        #printableReportArea table.pdf-data-table td {
            border: 0.5px solid #E2D9CE;
            padding: 6px 8px;
            word-wrap: break-word;
        }
        #printableReportArea table.pdf-data-table th {
            background-color: #FAF6F0;
            color: #2A1B14;
            font-weight: 700;
        }
        #printableReportArea .pdf-section-heading {
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: #2A1B14;
            margin: 0 0 7px 0;
            page-break-after: avoid;
            break-after: avoid;
        }
        #printableReportArea table.pdf-data-table tr {
            page-break-inside: avoid;
            break-inside: avoid;
        }
        #printableReportArea table.pdf-data-table thead {
            display: table-header-group;
        }
        @media (max-width: 575.98px) {
            .lux-stat-card {
                padding: 14px 16px;
            }
            .lux-stat-val {
                font-size: 20px;
                white-space: normal;
                flex-wrap: wrap;
            }
            .lux-stat-sub {
                min-height: 0;
            }
            .dashboard-chart-wrap {
                height: 240px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="screen-dashboard-only">
        <div class="dashboard-toolbar">
            <div class="d-flex flex-wrap align-items-center gap-2">
                <span class="text-uppercase fw-bold" style="font-size: 10px; letter-spacing: 1.1px; color: #8C7A6B;">Kỳ thống kê:</span>
                <div class="period-filter-group">
                    <a href="<%= ResolveUrl("~/Admin/Dashboard.aspx?period=7DAYS") %>" class='period-btn <%= SelectedPeriod == "7DAYS" ? "active" : "" %>'>7 ngày gần đây</a>
                    <a href="<%= ResolveUrl("~/Admin/Dashboard.aspx?period=THIS_WEEK") %>" class='period-btn <%= SelectedPeriod == "THIS_WEEK" ? "active" : "" %>'>Tuần này</a>
                    <a href="<%= ResolveUrl("~/Admin/Dashboard.aspx?period=THIS_MONTH") %>" class='period-btn <%= SelectedPeriod == "THIS_MONTH" ? "active" : "" %>'>Tháng này</a>
                    <a href="<%= ResolveUrl("~/Admin/Dashboard.aspx?period=LAST_MONTH") %>" class='period-btn <%= SelectedPeriod == "LAST_MONTH" ? "active" : "" %>'>Tháng trước</a>
                </div>
                <span class="text-muted" style="font-size: 11.5px;">
                    (<asp:Literal ID="litDateRangeText" runat="server"></asp:Literal>)
                </span>
            </div>

            <button type="button" id="btnExportPdf" class="btn-export-pdf" onclick="exportDashboardPdf()">
                <svg xmlns="http://www.w3.org/2000/svg" width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                    <polyline points="14 2 14 8 20 8"></polyline>
                    <line x1="12" y1="18" x2="12" y2="12"></line>
                    <polyline points="9 15 12 18 15 15"></polyline>
                </svg>
                <span id="btnExportPdfText">Xuất Báo Cáo PDF</span>
            </button>
        </div>

        <div class="row row-cols-1 row-cols-sm-2 row-cols-lg-3 row-cols-xl-5 g-3 mb-4">
            <div class="col">
                <div class="lux-stat-card">
                    <div class="lux-stat-label">Tổng Doanh Thu</div>
                    <div class="lux-stat-val" style="color: #6B4E16;">
                        <asp:Literal ID="litAllTimeRevenue" runat="server">0 đ</asp:Literal>
                    </div>
                    <div class="lux-stat-sub">
                        Tích lũy toàn hệ thống
                    </div>
                </div>
            </div>

            <div class="col">
                <div class="lux-stat-card">
                    <div class="lux-stat-label">Doanh Thu Kỳ Chọn</div>
                    <div class="lux-stat-val" style="color: #872F35;">
                        <asp:Literal ID="litRevenue" runat="server">0 đ</asp:Literal>
                    </div>
                    <div class="lux-stat-sub">
                        Ghi nhận từ <strong class="text-nowrap" style="color: #2A1B14;"><asp:Literal ID="litCompletedPeriodOrders" runat="server">0</asp:Literal> đơn</strong> hoàn tất
                    </div>
                </div>
            </div>

            <div class="col">
                <div class="lux-stat-card">
                    <div class="lux-stat-label">Đơn Hàng Chờ Xử Lý</div>
                    <div class="lux-stat-val">
                        <asp:Literal ID="litPendingOrders" runat="server">0</asp:Literal> <span style="font-size: 13px; font-weight: 500; color: #6E5D50;">đơn</span>
                    </div>
                    <div class="lux-stat-sub"><asp:Literal ID="litPendingOrdersSub" runat="server">Cần xác nhận và cắm hoa</asp:Literal></div>
                </div>
            </div>

            <div class="col">
                <div class="lux-stat-card">
                    <div class="lux-stat-label">Giá Trị TB / Đơn</div>
                    <div class="lux-stat-val">
                        <asp:Literal ID="litAvgOrderValue" runat="server">0 đ</asp:Literal>
                    </div>
                    <div class="lux-stat-sub">
                        Bình quân đơn hoàn tất kỳ này
                    </div>
                </div>
            </div>

            <div class="col">
                <div class="lux-stat-card">
                    <div class="lux-stat-label">Danh Mục &amp; Thành Viên</div>
                    <div class="lux-stat-val">
                        <asp:Literal ID="litTotalFlowers" runat="server">0</asp:Literal> <span style="font-size: 13px; font-weight: 500; color: #6E5D50;">mẫu hoa</span>
                    </div>
                    <div class="lux-stat-sub">
                        Phục vụ <strong class="text-nowrap" style="color: #2A1B14;"><asp:Literal ID="litTotalUsers" runat="server">0</asp:Literal> thành viên</strong>
                    </div>
                </div>
            </div>
        </div>

        <div class="row g-4 mb-4">
            <div class="col-12 col-lg-8">
                <div class="admin-card h-100" style="border-color: #EAE0D5;">
                    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4 pb-2" style="border-bottom: 1px solid #F2ECE4;">
                        <div>
                            <div class="lux-section-title">Biểu Đồ Doanh Thu (<asp:Literal ID="litChartSubtitle" runat="server">7 ngày gần đây</asp:Literal>)</div>
                            <small class="text-muted" style="font-size: 12px;">Thống kê dòng tiền ghi nhận từ đơn hàng hoàn tất</small>
                        </div>
                        <span class="text-uppercase fw-semibold" style="font-size: 11px; letter-spacing: 1px; color: #8C7A6B;">Đơn vị: VNĐ</span>
                    </div>
                    <div class="dashboard-chart-wrap">
                        <canvas id="revenueChart"></canvas>
                    </div>
                </div>
            </div>

            <div class="col-12 col-lg-4">
                <div class="admin-card h-100" style="border-color: #EAE0D5;">
                    <div class="mb-3 pb-2" style="border-bottom: 1px solid #F2ECE4;">
                        <div class="lux-section-title">Tỷ Lệ Trạng Thái Đơn</div>
                        <small class="text-muted" style="font-size: 12px;">Phân bổ đơn hàng trong kỳ thống kê</small>
                    </div>
                    <div class="doughnut-chart-wrap">
                        <canvas id="orderStatusChart"></canvas>
                    </div>
                    <div class="status-legend-list">
                        <div class="status-legend-item">
                            <span><i class="status-dot" style="background-color: #8A6824;"></i>Hoàn tất</span>
                            <strong><asp:Literal ID="litCountCompleted" runat="server">0</asp:Literal></strong>
                        </div>
                        <div class="status-legend-item">
                            <span><i class="status-dot" style="background-color: #C9A961;"></i>Đang thực hiện</span>
                            <strong><asp:Literal ID="litCountProcessing" runat="server">0</asp:Literal></strong>
                        </div>
                        <div class="status-legend-item">
                            <span><i class="status-dot" style="background-color: #D8CBB8;"></i>Chờ xác nhận</span>
                            <strong><asp:Literal ID="litCountPending" runat="server">0</asp:Literal></strong>
                        </div>
                        <div class="status-legend-item">
                            <span><i class="status-dot" style="background-color: #872F35;"></i>Đã hủy</span>
                            <strong><asp:Literal ID="litCountCancelled" runat="server">0</asp:Literal></strong>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="row g-4 mb-4">
            <div class="col-12 col-lg-6">
                <div class="admin-card h-100" style="border-color: #EAE0D5;">
                    <div class="mb-3 pb-2" style="border-bottom: 1px solid #F2ECE4;">
                        <div class="lux-section-title">Hoa Bán Chạy</div>
                        <small class="text-muted" style="font-size: 12px;">Xếp hạng theo số lượng đặt hàng hợp lệ</small>
                    </div>
                    <div class="list-group list-group-flush">
                        <asp:Repeater ID="rptTopFlowers" runat="server">
                            <ItemTemplate>
                                <div class="list-group-item px-0 py-3 d-flex align-items-center justify-content-between gap-2" style="border-color: #F4EFE9;">
                                    <div class="d-flex align-items-center gap-2" style="min-width: 0;">
                                        <span class="lux-rank-num"><%# Container.ItemIndex + 1 %></span>
                                        <img src='<%# ResolveUrl(Eval("HinhAnhChinh").ToString()) %>' alt="Hoa" style="width: 42px; height: 42px; object-fit: cover; border-radius: 10px; border: 1px solid #EAE0D5; flex-shrink: 0;" />
                                        <div style="min-width: 0;">
                                            <div class="fw-bold text-truncate" style="font-size: 13px; color: #2A1B14;"><%# Eval("TenBoHoa") %></div>
                                            <small class="text-muted d-block text-truncate" style="font-size: 11px;"><%# Eval("TenDanhMuc") %></small>
                                        </div>
                                    </div>
                                    <div class="text-end text-nowrap flex-shrink-0">
                                        <div class="fw-bold" style="font-size: 13px; color: #872F35;"><%# string.Format("{0:#,##0} đ", Eval("TongDoanhThuHoa")) %></div>
                                        <small class="text-muted" style="font-size: 11px;"><%# Eval("TongSoLuongBan") %> bó đã bán</small>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>

            <div class="col-12 col-lg-6">
                <div class="admin-card h-100" style="border-color: #EAE0D5;">
                    <div class="mb-3 pb-2" style="border-bottom: 1px solid #F2ECE4;">
                        <div class="lux-section-title">Danh Mục Nổi Bật</div>
                        <small class="text-muted" style="font-size: 12px;">Top 5 dòng sản phẩm đóng góp doanh thu cao nhất</small>
                    </div>
                    <div class="list-group list-group-flush">
                        <asp:Repeater ID="rptTopCategories" runat="server">
                            <ItemTemplate>
                                <div class="list-group-item px-0 py-3" style="border-color: #F4EFE9;">
                                    <div class="d-flex align-items-center justify-content-between gap-2">
                                        <div class="d-flex align-items-center gap-2" style="min-width: 0;">
                                            <span class="lux-rank-num"><%# Container.ItemIndex + 1 %></span>
                                            <div style="min-width: 0;">
                                                <div class="fw-bold text-truncate" style="font-size: 13px; color: #2A1B14;"><%# Eval("TenDanhMuc") %></div>
                                                <small class="text-muted" style="font-size: 11px;"><%# Eval("TongSoLuong") %> bó đã bán</small>
                                            </div>
                                        </div>
                                        <div class="d-flex align-items-center gap-2 flex-shrink-0">
                                            <span class="lux-cat-pct-pill"><%# Eval("TyLePhanTram") %>%</span>
                                            <span class="fw-bold" style="font-size: 13px; color: #872F35;"><%# string.Format("{0:#,##0} đ", Eval("DoanhThuDanhMuc")) %></span>
                                        </div>
                                    </div>
                                    <div class="lux-cat-progress">
                                        <div class="lux-cat-progress-bar" style='width: <%# Eval("DoRongThanh") %>%;'></div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>
        </div>

        <div class="row g-4">
            <div class="col-12">
                <div class="admin-card" style="border-color: #EAE0D5;">
                    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3 pb-2" style="border-bottom: 1px solid #F2ECE4;">
                        <div>
                            <div class="lux-section-title">Đơn Hàng Mới Cần Xử Lý</div>
                            <small class="text-muted" style="font-size: 12px;">Danh sách đơn đặt hoa gần nhất trên hệ thống</small>
                        </div>
                        <a href="<%= ResolveUrl("~/Admin/ManageOrders.aspx") %>" class="btn btn-sm btn-outline-dark px-3" style="border-radius: 8px; font-size: 12px;">
                            Xem tất cả đơn hàng
                        </a>
                    </div>

                    <div class="table-responsive">
                        <asp:GridView ID="gvRecentOrders" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle dashboard-orders-table" GridLines="None">
                            <Columns>
                                <asp:BoundField DataField="MaDonHangCode" HeaderText="Mã đơn" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap" ItemStyle-ForeColor="#872F35" />
                                <asp:BoundField DataField="HoTenNguoiNhan" HeaderText="Người nhận" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-semibold text-nowrap" />
                                <asp:BoundField DataField="SoDienThoaiNguoiNhan" HeaderText="Số điện thoại" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap" />
                                <asp:TemplateField HeaderText="Ngày giao" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                        <%# Convert.ToDateTime(Eval("NgayGiaoHang")).ToString("dd/MM/yyyy") %> (<%# Eval("GioGiaoHang") %>)
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Tổng thanh toán" HeaderStyle-CssClass="text-muted text-nowrap" ItemStyle-CssClass="fw-bold text-nowrap">
                                    <ItemTemplate>
                                        <%# string.Format("{0:#,##0} đ", Eval("TongThanhToan")) %>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Trạng thái" HeaderStyle-CssClass="text-muted text-center text-nowrap" ItemStyle-CssClass="text-center text-nowrap">
                                    <ItemTemplate>
                                        <span class='lux-status <%# Eval("BadgeClass") %>'><%# Eval("TenTrangThaiTiengViet") %></span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end text-nowrap" ItemStyle-CssClass="text-end text-nowrap">
                                    <ItemTemplate>
                                        <a href='<%# ResolveUrl("~/Admin/ManageOrders.aspx?id=" + Eval("MaDonHang")) %>' class="act-btn act-view" title="Chi tiết đơn hàng">
                                            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" /><circle cx="12" cy="12" r="3" /></svg>
                                        </a>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="pdf-offscreen-wrapper">
        <div id="printableReportArea">
            <div style="padding-bottom: 16px; border-bottom: 1px solid #D8C8B8; margin-bottom: 22px;">
                <table style="width: 100%; table-layout: fixed; border-collapse: collapse;">
                    <tr>
                        <td style="width: 45%; vertical-align: bottom; border: none; padding: 0;">
                            <div style="font-family: 'Playfair Display', Georgia, serif; font-size: 21px; font-weight: 600; letter-spacing: 2px; color: #2A1B14; line-height: 1.1; text-transform: uppercase;">
                                HAUTE FLOWERS
                            </div>
                            <div style="font-size: 9px; font-weight: 600; text-transform: uppercase; letter-spacing: 2px; color: #8C7A6B; margin-top: 6px;">
                                Tiệm Hoa Tươi Nghệ Thuật
                            </div>
                            <div style="font-size: 10px; font-weight: 400; color: #7A6B5F; margin-top: 6px;">
                                TP. Cao Lãnh, Đồng Tháp &nbsp;·&nbsp; 0379 226 372
                            </div>
                        </td>
                        <td style="width: 55%; vertical-align: bottom; text-align: right; border: none; padding: 0;">
                            <div style="font-size: 13px; font-weight: 700; text-transform: uppercase; letter-spacing: 1px; color: #2A1B14; line-height: 1.25;">
                                Báo Cáo Thống Kê Kinh Doanh
                            </div>
                            <div style="font-size: 11.5px; font-weight: 400; color: #2A1B14; margin-top: 5px; line-height: 1.35;">
                                <asp:Literal ID="litPrintPeriodName" runat="server"></asp:Literal>
                                <span style="color: #6E5D50;">(<asp:Literal ID="litPrintDateRange" runat="server"></asp:Literal>)</span>
                            </div>
                            <div style="font-size: 9.5px; font-weight: 400; color: #9A8A7C; margin-top: 5px;">
                                Xuất báo cáo: <asp:Literal ID="litPrintExportedAt" runat="server"></asp:Literal>
                            </div>
                        </td>
                    </tr>
                </table>
            </div>

            <div style="font-size: 12px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; color: #2A1B14; margin: 0 0 7px 0;">I. Tổng Hợp Chỉ Số Kinh Doanh Trong Kỳ</div>
            <table class="pdf-data-table" style="margin-bottom: 16px;">
                <thead>
                    <tr>
                        <th style="width: 28%;">Doanh thu trong kỳ</th>
                        <th style="width: 20%;">Đơn hoàn tất</th>
                        <th style="width: 20%;">Đơn đã hủy</th>
                        <th style="width: 32%;">Giá trị trung bình / đơn</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td style="font-weight: 700; color: #872F35; font-size: 12.5px;"><asp:Literal ID="litPrintRevenue" runat="server"></asp:Literal></td>
                        <td style="font-weight: 600;"><asp:Literal ID="litPrintCompleted" runat="server"></asp:Literal> đơn</td>
                        <td style="font-weight: 600;"><asp:Literal ID="litPrintCancelled" runat="server"></asp:Literal> đơn</td>
                        <td style="font-weight: 600;"><asp:Literal ID="litPrintAvgOrder" runat="server"></asp:Literal></td>
                    </tr>
                </tbody>
            </table>

            <div style="font-size: 12px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; color: #2A1B14; margin: 0 0 7px 0;">II. Chi Tiết Doanh Thu Theo Ngày</div>
            <table class="pdf-data-table" style="margin-bottom: 16px;">
                <thead>
                    <tr>
                        <th style="width: 12%; text-align: center;">STT</th>
                        <th style="width: 36%;">Ngày ghi nhận</th>
                        <th style="width: 24%; text-align: center;">Số đơn hoàn tất</th>
                        <th style="width: 28%; text-align: right;">Doanh thu (VNĐ)</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptPrintDailyRevenue" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td style="text-align: center;"><%# Container.ItemIndex + 1 %></td>
                                <td><%# Eval("NgayHienThi") %></td>
                                <td style="text-align: center;"><%# Eval("SoDon") %></td>
                                <td style="text-align: right; font-weight: 600;"><%# string.Format("{0:#,##0} đ", Eval("DoanhThu")) %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>

            <div style="font-size: 12px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; color: #2A1B14; margin: 0 0 7px 0;">III. Top 5 Tác Phẩm Hoa Bán Chạy Nhất</div>
            <table class="pdf-data-table" style="margin-bottom: 22px;">
                <thead>
                    <tr>
                        <th style="width: 9%; text-align: center;">Hạng</th>
                        <th style="width: 39%;">Tên tác phẩm hoa</th>
                        <th style="width: 25%;">Danh mục</th>
                        <th style="width: 10%; text-align: center;">Đã bán</th>
                        <th style="width: 17%; text-align: right;">Doanh thu</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptPrintTopFlowers" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td style="text-align: center; font-weight: 700;"><%# Container.ItemIndex + 1 %></td>
                                <td style="font-weight: 600;"><%# Eval("TenBoHoa") %></td>
                                <td><%# Eval("TenDanhMuc") %></td>
                                <td style="text-align: center;"><%# Eval("TongSoLuongBan") %></td>
                                <td style="text-align: right; font-weight: 600;"><%# string.Format("{0:#,##0} đ", Eval("TongDoanhThuHoa")) %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>

            <table style="width: 100%; table-layout: fixed; border-collapse: collapse; margin-top: 18px; text-align: center; font-size: 11.5px;">
                <tr>
                    <td style="width: 50%; border: none;">
                        <div style="font-weight: 700;">Người Lập Báo Cáo</div>
                        <div style="font-style: italic; color: #6E5D50; font-size: 10.5px; margin-top: 2px;">(Ký và ghi rõ họ tên)</div>
                    </td>
                    <td style="width: 50%; border: none;">
                        <div style="font-weight: 700;">Quản Lý Cửa Hàng</div>
                        <div style="font-style: italic; color: #6E5D50; font-size: 10.5px; margin-top: 2px;">(Xác nhận &amp; đóng dấu)</div>
                    </td>
                </tr>
            </table>
        </div>
    </div>

    <script>
// @ts-nocheck
function exportDashboardPdf() {
    var element = document.getElementById('printableReportArea');
    var btn = document.getElementById('btnExportPdf');
    var btnText = document.getElementById('btnExportPdfText');
    if (!element) return;

    if (typeof html2pdf === 'undefined') {
        window.print();
        return;
    }

    if (btn) btn.disabled = true;
    if (btnText) btnText.innerText = 'Đang tạo PDF...';

    var fileName = '<%= PdfFileName %>';
    var opt = {
        margin: [12, 12, 12, 12],
        filename: fileName,
        image: { type: 'jpeg', quality: 0.98 },
        html2canvas: {
            scale: 2,
            width: 695,
            windowWidth: 695,
            scrollX: 0,
            scrollY: 0,
            x: 0,
            y: 0,
            useCORS: true,
            logging: false,
            onclone: function (clonedDoc) {
                var clonedWrapper = clonedDoc.querySelector('.pdf-offscreen-wrapper');
                if (clonedWrapper) {
                    clonedWrapper.style.opacity = '1';
                    clonedWrapper.style.visibility = 'visible';
                }
            }
        },
        jsPDF: { unit: 'mm', format: 'a4', orientation: 'portrait' },
        pagebreak: { mode: ['css', 'legacy'] }
    };

    html2pdf().set(opt).from(element).save().then(function () {
        if (btn) btn.disabled = false;
        if (btnText) btnText.innerText = 'Xuất Báo Cáo PDF';
    }).catch(function () {
        if (btn) btn.disabled = false;
        if (btnText) btnText.innerText = 'Xuất Báo Cáo PDF';
    });
}

document.addEventListener('DOMContentLoaded', function () {
    var revCanvas = document.getElementById('revenueChart');
    if (revCanvas) {
        var ctx = revCanvas.getContext('2d');
        var gradient = ctx.createLinearGradient(0, 0, 0, 300);
        gradient.addColorStop(0, 'rgba(135, 47, 53, 0.92)');
        gradient.addColorStop(1, 'rgba(201, 169, 97, 0.5)');

        var chartLabels = JSON.parse('<%= ChartLabelsJson %>');
        var chartFullDates = JSON.parse('<%= ChartFullDatesJson %>');
        var chartValues = JSON.parse('<%= ChartDataJson %>');

        new Chart(ctx, {
            type: 'bar',
            data: {
                labels: chartLabels,
                datasets: [{
                    label: 'Doanh thu (VNĐ)',
                    data: chartValues,
                    backgroundColor: gradient,
                    borderColor: '#872F35',
                    borderWidth: 1,
                    borderRadius: 8,
                    barPercentage: 0.72,
                    categoryPercentage: 0.84
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { display: false },
                    tooltip: {
                        backgroundColor: '#2A1B14',
                        titleColor: '#C9A961',
                        bodyColor: '#FFFFFF',
                        padding: 12,
                        cornerRadius: 8,
                        callbacks: {
                            title: function (items) {
                                var idx = items[0].dataIndex;
                                return 'Ngày ' + (chartFullDates[idx] || items[0].label);
                            },
                            label: function (context) {
                                return 'Doanh thu: ' + Number(context.raw).toLocaleString('vi-VN') + ' đ';
                            }
                        }
                    }
                },
                scales: {
                    x: {
                        grid: { display: false },
                        ticks: {
                            color: '#6E5D50',
                            font: { size: 9.5, weight: '600' },
                            maxRotation: 0,
                            minRotation: 0,
                            autoSkip: false
                        }
                    },
                    y: {
                        beginAtZero: true,
                        border: { display: false },
                        grid: { color: '#F0E9E0', borderDash: [4, 4] },
                        ticks: {
                            color: '#6E5D50',
                            font: { size: 11.5 },
                            callback: function (value) {
                                return Number(value).toLocaleString('vi-VN') + ' đ';
                            }
                        }
                    }
                }
            }
        });
    }

    var statusCanvas = document.getElementById('orderStatusChart');
    if (statusCanvas) {
        var statusData = JSON.parse('<%= StatusChartDataJson %>');
        var totalStatus = statusData.reduce(function (a, b) { return a + b; }, 0);
        var displayData = totalStatus > 0 ? statusData : [1];
        var displayColors = totalStatus > 0
            ? ['#8A6824', '#C9A961', '#D8CBB8', '#872F35']
            : ['#F0E9E0'];

        new Chart(statusCanvas.getContext('2d'), {
            type: 'doughnut',
            data: {
                labels: totalStatus > 0
                    ? ['Hoàn tất', 'Đang thực hiện', 'Chờ xác nhận', 'Đã hủy']
                    : ['Chưa có đơn hàng'],
                datasets: [{
                    data: displayData,
                    backgroundColor: displayColors,
                    borderColor: '#FFFFFF',
                    borderWidth: 2,
                    hoverOffset: 4
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '66%',
                plugins: {
                    legend: { display: false },
                    tooltip: {
                        enabled: totalStatus > 0,
                        backgroundColor: '#2A1B14',
                        titleColor: '#C9A961',
                        bodyColor: '#FFFFFF',
                        padding: 10,
                        cornerRadius: 8
                    }
                }
            }
        });
    }
});
</script>
</asp:Content>