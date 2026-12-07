<%@ Page Title="Tổng Quan Dashboard" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="HuynhTramFlowers.Admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .lux-stat-card {
            background-color: #FFFFFF;
            border-radius: 16px;
            padding: 24px 26px;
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
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.4px;
            text-transform: uppercase;
            color: #8C7A6B;
            margin-bottom: 12px;
        }
        .lux-stat-val {
            font-family: 'Be Vietnam Pro', sans-serif;
            font-size: 26px;
            font-weight: 700;
            font-style: normal;
            color: #2A1B14;
            line-height: 1.2;
            min-height: 34px;
            display: flex;
            align-items: baseline;
            gap: 5px;
            white-space: nowrap;
        }
        .lux-stat-sub {
            font-size: 12px;
            line-height: 1.45;
            color: #9A8A7C;
            margin-top: 14px;
            padding-top: 12px;
            border-top: 1px dashed #EAE0D5;
            min-height: 48px;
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
        .dashboard-chart-wrap {
            height: 310px;
        }
        .dashboard-orders-table {
            width: 100%;
            margin-bottom: 0;
            font-size: 12.5px;
        }
        .dashboard-orders-table th {
            font-size: 11.5px;
            font-weight: 600;
            padding: 10px 6px !important;
            white-space: nowrap;
        }
        .dashboard-orders-table td {
            padding: 9px 6px !important;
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
        @media (max-width: 575.98px) {
            .lux-stat-card {
                padding: 18px 18px;
            }
            .lux-stat-val {
                font-size: 22px;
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
    <div class="row g-4 mb-4">
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="lux-stat-card">
                <div class="lux-stat-label">Tổng Doanh Thu</div>
                <div class="lux-stat-val" style="color: #872F35;">
                    <asp:Literal ID="litRevenue" runat="server">0 đ</asp:Literal>
                </div>
                <div class="lux-stat-sub">Doanh thu ghi nhận từ đơn hoàn tất</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="lux-stat-card">
                <div class="lux-stat-label">Đơn Hàng Chờ Xử Lý</div>
                <div class="lux-stat-val">
                    <asp:Literal ID="litPendingOrders" runat="server">0</asp:Literal> <span style="font-size: 14px; font-weight: 500; color: #6E5D50;">đơn</span>
                </div>
                <div class="lux-stat-sub">Cần xác nhận và chuẩn bị cắm hoa</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="lux-stat-card">
                <div class="lux-stat-label">Bó Hoa Đang Kinh Doanh</div>
                <div class="lux-stat-val">
                    <asp:Literal ID="litTotalFlowers" runat="server">0</asp:Literal> <span style="font-size: 14px; font-weight: 500; color: #6E5D50;">tác phẩm</span>
                </div>
                <div class="lux-stat-sub">Bộ sưu tập thiết kế hiện hành</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="lux-stat-card">
                <div class="lux-stat-label">Khách Hàng Thành Viên</div>
                <div class="lux-stat-val">
                    <asp:Literal ID="litTotalUsers" runat="server">0</asp:Literal> <span style="font-size: 14px; font-weight: 500; color: #6E5D50;">tài khoản</span>
                </div>
                <div class="lux-stat-sub">Thành viên đăng ký tích điểm VIP</div>
            </div>
        </div>
    </div>

    <div class="row g-4 mb-4">
        <div class="col-12 col-lg-7">
            <div class="admin-card h-100" style="border-color: #EAE0D5;">
                <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4 pb-2" style="border-bottom: 1px solid #F2ECE4;">
                    <div>
                        <div class="lux-section-title">Biểu Đồ Doanh Thu Gần Đây</div>
                        <small class="text-muted" style="font-size: 12px;">Thống kê dòng tiền theo ngày</small>
                    </div>
                    <span class="text-uppercase fw-semibold" style="font-size: 11px; letter-spacing: 1px; color: #8C7A6B;">Đơn vị: VNĐ</span>
                </div>
                <div class="dashboard-chart-wrap">
                    <canvas id="revenueChart"></canvas>
                </div>
            </div>
        </div>

        <div class="col-12 col-lg-5">
            <div class="admin-card h-100" style="border-color: #EAE0D5;">
                <div class="mb-3 pb-2" style="border-bottom: 1px solid #F2ECE4;">
                    <div class="lux-section-title">Hoa Bán Chạy</div>
                    <small class="text-muted" style="font-size: 12px;">Xếp hạng theo số lượng đặt hàng</small>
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
    </div>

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

   <script>
// @ts-nocheck
document.addEventListener('DOMContentLoaded', function () {
    var canvas = document.getElementById('revenueChart');
    if (!canvas) return;
    var ctx = canvas.getContext('2d');
    var gradient = ctx.createLinearGradient(0, 0, 0, 300);
    gradient.addColorStop(0, 'rgba(135, 47, 53, 0.92)');
    gradient.addColorStop(1, 'rgba(201, 169, 97, 0.5)');

    var chartLabels = JSON.parse('<%= ChartLabelsJson %>');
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
                borderRadius: 10,
                barPercentage: 0.75,
                categoryPercentage: 0.85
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
                        label: function (context) {
                            return 'Doanh thu: ' + Number(context.raw).toLocaleString('vi-VN') + ' đ';
                        }
                    }
                }
            },
            scales: {
                x: {
                    grid: { display: false },
                    ticks: { color: '#6E5D50', font: { size: 12, weight: '600' } }
                },
                y: {
                    beginAtZero: true,
                    border: { display: false },
                    grid: { color: '#F0E9E0', borderDash: [4, 4] },
                    ticks: {
                        color: '#6E5D50',
                        font: { size: 12 },
                        callback: function (value) {
                            return Number(value).toLocaleString('vi-VN') + ' đ';
                        }
                    }
                }
            }
        }
    });
});
</script>
</asp:Content>