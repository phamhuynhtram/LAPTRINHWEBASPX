<%@ Page Title="Tổng Quan Dashboard" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="HuynhTramFlowers.Admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <!-- Thư viện Chart.js cho biểu đồ doanh thu -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .stat-card {
            background-color: #FFFFFF;
            border-radius: 16px;
            padding: 24px;
            border: 1px solid #ECE5DE;
            box-shadow: 0 4px 16px rgba(0,0,0,0.03);
            display: flex;
            align-items: center;
            gap: 20px;
        }
        .stat-icon {
            width: 55px;
            height: 55px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }
        .stat-val {
            font-size: 24px;
            font-weight: 700;
            color: #2A1B14;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <!-- 4 Stats Cards -->
    <div class="row g-4 mb-4">
        <!-- Doanh thu -->
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="stat-card">
                <div class="stat-icon" style="background-color: #FEF3E2; color: #D1B073;">💰</div>
                <div>
                    <small class="text-muted text-uppercase fw-bold" style="font-size: 11px;">TỔNG DOANH THU</small>
                    <div class="stat-val text-success">
                        <asp:Literal ID="litRevenue" runat="server">0 đ</asp:Literal>
                    </div>
                </div>
            </div>
        </div>

        <!-- Đơn chờ xác nhận -->
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="stat-card">
                <div class="stat-icon" style="background-color: #FEEEEE; color: #872F35;">📦</div>
                <div>
                    <small class="text-muted text-uppercase fw-bold" style="font-size: 11px;">ĐƠN CẦN XỬ LÝ</small>
                    <div class="stat-val text-danger">
                        <asp:Literal ID="litPendingOrders" runat="server">0</asp:Literal> đơn
                    </div>
                </div>
            </div>
        </div>

        <!-- Bó hoa đang bán -->
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="stat-card">
                <div class="stat-icon" style="background-color: #E8F5E9; color: #2E7D32;">💐</div>
                <div>
                    <small class="text-muted text-uppercase fw-bold" style="font-size: 11px;">BÓ HOA KINH DOANH</small>
                    <div class="stat-val text-primary">
                        <asp:Literal ID="litTotalFlowers" runat="server">22</asp:Literal> mẫu
                    </div>
                </div>
            </div>
        </div>

        <!-- Khách hàng -->
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="stat-card">
                <div class="stat-icon" style="background-color: #EDE7F6; color: #512DA8;">👥</div>
                <div>
                    <small class="text-muted text-uppercase fw-bold" style="font-size: 11px;">KHÁCH HÀNG THÀNH VIÊN</small>
                    <div class="stat-val">
                        <asp:Literal ID="litTotalUsers" runat="server">0</asp:Literal>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Chart & Top Selling Flowers -->
    <div class="row g-4 mb-4">
        <!-- Biểu đồ doanh thu 7 ngày -->
        <div class="col-12 col-lg-8">
            <div class="admin-card h-100">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h6 class="fw-bold mb-0" style="color: #7A3B3B;">📈 Biểu Đồ Doanh Thu Gần Đây</h6>
                    <span class="badge bg-light text-dark border">Đơn vị: VNĐ</span>
                </div>
                <div style="height: 300px;">
                    <canvas id="revenueChart"></canvas>
                </div>
            </div>
        </div>

        <!-- Top 5 Bó Hoa Bán Chạy -->
        <div class="col-12 col-lg-4">
            <div class="admin-card h-100">
                <h6 class="fw-bold mb-3" style="color: #7A3B3B;">🏆 Top Bó Hoa Bán Chạy</h6>
                <div class="list-group list-group-flush">
                    <asp:Repeater ID="rptTopFlowers" runat="server">
                        <ItemTemplate>
                            <div class="list-group-item px-0 py-2 d-flex align-items-center justify-content-between">
                                <div class="d-flex align-items-center gap-2">
                                    <img src='<%# ResolveUrl(Eval("HinhAnhChinh").ToString()) %>' alt="Hoa" style="width: 40px; height: 40px; object-fit: cover; border-radius: 8px;" />
                                    <div>
                                        <div class="fw-bold" style="font-size: 13px;"><%# Eval("TenBoHoa") %></div>
                                        <small class="text-muted"><%# Eval("TenDanhMuc") %></small>
                                    </div>
                                </div>
                                <div class="text-end">
                                    <span class="badge bg-warning text-dark"><%# Eval("TongSoLuongBan") %> bó</span>
                                    <div class="small fw-bold text-success"><%# string.Format("{0:#,##0} đ", Eval("TongDoanhThuHoa")) %></div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </div>

    <!-- Recent Orders Table -->
    <div class="admin-card">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h6 class="fw-bold mb-0" style="color: #7A3B3B;">📋 Các Đơn Hàng Mới Cần Xử Lý</h6>
            <a href="<%= ResolveUrl("~/Admin/ManageOrders.aspx") %>" class="btn btn-sm btn-outline-dark" style="border-radius: 8px;">
                Xem tất cả đơn hàng →
            </a>
        </div>

        <div class="table-responsive">
            <asp:GridView ID="gvRecentOrders" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="MaDonHangCode" HeaderText="Mã đơn" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold text-danger" />
                    <asp:BoundField DataField="HoTenNguoiNhan" HeaderText="Người nhận" HeaderStyle-CssClass="text-muted" />
                    <asp:BoundField DataField="SoDienThoaiNguoiNhan" HeaderText="Số điện thoại" HeaderStyle-CssClass="text-muted" />
                    <asp:TemplateField HeaderText="Ngày giao" HeaderStyle-CssClass="text-muted">
                        <ItemTemplate>
                            <%# Convert.ToDateTime(Eval("NgayGiaoHang")).ToString("dd/MM/yyyy") %> (<%# Eval("GioGiaoHang") %>)
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Tổng thanh toán" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold text-success">
                        <ItemTemplate>
                            <%# string.Format("{0:#,##0} đ", Eval("TongThanhToan")) %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Trạng thái" HeaderStyle-CssClass="text-muted">
                        <ItemTemplate>
                            <span class='badge <%# Eval("BadgeClass") %>'><%# Eval("TenTrangThaiTiengViet") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end" ItemStyle-CssClass="text-end">
                        <ItemTemplate>
                            <a href='<%# ResolveUrl("~/Admin/ManageOrders.aspx?id=" + Eval("MaDonHang")) %>' class="btn btn-sm btn-outline-primary" style="border-radius: 6px; font-size: 11px;">
                                Chi tiết
                            </a>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <!-- Script render Chart.js -->
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var ctx = document.getElementById('revenueChart').getContext('2d');
            var chart = new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: <%= ChartLabelsJson %>,
                    datasets: [{
                        label: 'Doanh thu thực tế (VNĐ)',
                        data: <%= ChartDataJson %>,
                        backgroundColor: 'rgba(135, 47, 53, 0.75)',
                        borderColor: '#872F35',
                        borderWidth: 1.5,
                        borderRadius: 8
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: {
                                callback: function (value) {
                                    return value.toLocaleString('vi-VN') + ' đ';
                                }
                            }
                        }
                    }
                }
            });
        });
    </script>
</asp:Content>
