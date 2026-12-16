using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.Script.Serialization;
using System.Web.UI;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Admin
{
    public partial class Dashboard : Page
    {
        private DonHangDAL donHangDAL = new DonHangDAL();
        private BoHoaDAL boHoaDAL = new BoHoaDAL();

        public string ChartLabelsJson = "[]";
        public string ChartFullDatesJson = "[]";
        public string ChartDataJson = "[]";
        public string StatusChartDataJson = "[0,0,0,0]";
        public string PdfFileName = "BaoCao_HAUTE_Flowers.pdf";
        public string SelectedPeriod = "7DAYS";
        private decimal allTimeRevenue = 0;

        // xử lý lọc kỳ thống kê
        protected void Page_Load(object sender, EventArgs e)
        {
            string periodParam = (Request.QueryString["period"] ?? "7DAYS").ToUpper();
            if (periodParam != "7DAYS" && periodParam != "THIS_WEEK" && periodParam != "THIS_MONTH" && periodParam != "LAST_MONTH")
            {
                periodParam = "7DAYS";
            }
            SelectedPeriod = periodParam;

            if (!IsPostBack)
            {
                BindAllDashboardData();
            }
        }

        // tải dữ liệu bảng thống kê
        private void BindAllDashboardData()
        {
            DateTime startDate;
            DateTime endDate;
            string periodTitle;

            GetDateRange(SelectedPeriod, out startDate, out endDate, out periodTitle);

            string rangeText = string.Format("{0:dd/MM/yyyy} - {1:dd/MM/yyyy}", startDate, endDate);
            litDateRangeText.Text = rangeText;
            litChartSubtitle.Text = periodTitle;
            litPrintPeriodName.Text = periodTitle;
            litPrintDateRange.Text = rangeText;
            litPrintExportedAt.Text = DateTime.Now.ToString("dd/MM/yyyy HH:mm");
            PdfFileName = string.Format("BaoCao_HAUTE_Flowers_{0:ddMMyyyy}_{1:ddMMyyyy}.pdf", startDate, endDate);

            LoadGeneralStats();
            LoadPeriodAnalytics(startDate, endDate);
            LoadTopFlowers();
            LoadTopCategories();
            LoadRecentOrders();
        }

        // xác định khoảng thời gian thống kê
        private void GetDateRange(string period, out DateTime startDate, out DateTime endDate, out string title)
        {
            DateTime today = DateTime.Today;

            if (period == "THIS_WEEK")
            {
                int diff = (7 + (today.DayOfWeek - DayOfWeek.Monday)) % 7;
                startDate = today.AddDays(-1 * diff);
                endDate = startDate.AddDays(6);
                title = "Tuần này";
            }
            else if (period == "THIS_MONTH")
            {
                startDate = new DateTime(today.Year, today.Month, 1);
                endDate = startDate.AddMonths(1).AddDays(-1);
                title = string.Format("Tháng {0:MM/yyyy}", today);
            }
            else if (period == "LAST_MONTH")
            {
                DateTime firstDayThisMonth = new DateTime(today.Year, today.Month, 1);
                startDate = firstDayThisMonth.AddMonths(-1);
                endDate = firstDayThisMonth.AddDays(-1);
                title = string.Format("Tháng {0:MM/yyyy}", startDate);
            }
            else
            {
                startDate = today.AddDays(-6);
                endDate = today;
                title = "7 ngày gần đây";
            }
        }

        // thống kê chỉ số tổng quan
        private void LoadGeneralStats()
        {
            DataTable dtStats = donHangDAL.GetDashboardStats();
            if (dtStats.Rows.Count > 0)
            {
                DataRow r = dtStats.Rows[0];
                int pendingCount = 0;
                int.TryParse(r["DonChoXacNhan"].ToString(), out pendingCount);
                litPendingOrders.Text = pendingCount.ToString();
                litPendingOrdersSub.Text = pendingCount == 0
                    ? "Hiện chưa có đơn hàng nào cần xử lý"
                    : "Cần xác nhận và cắm hoa";
                litTotalUsers.Text = r["TongKhachHang"].ToString();
                allTimeRevenue = Convert.ToDecimal(r["TongDoanhThuToanShop"]);
                litAllTimeRevenue.Text = string.Format("{0:#,##0} đ", allTimeRevenue);
            }

            var allBouquets = boHoaDAL.GetAll();
            litTotalFlowers.Text = allBouquets.Count.ToString();
        }

        // thống kê doanh thu theo kỳ
        private void LoadPeriodAnalytics(DateTime startDate, DateTime endDate)
        {
            DateTime endExclusive = endDate.AddDays(1);

            string sqlDaily = @"
                SELECT 
                    CAST(NgayTao AS DATE) AS Ngay,
                    COUNT(*) AS SoDon,
                    ISNULL(SUM(TongThanhToan), 0) AS DoanhThu
                FROM DonHang
                WHERE TrangThaiDonHang = 'HOAN_TAT'
                  AND NgayTao >= @StartDate
                  AND NgayTao < @EndExclusive
                GROUP BY CAST(NgayTao AS DATE)";

            SqlParameter[] pDaily = new SqlParameter[]
            {
                new SqlParameter("@StartDate", startDate),
                new SqlParameter("@EndExclusive", endExclusive)
            };

            DataTable dtDaily = DatabaseHelper.ExecuteQuery(sqlDaily, pDaily);
            var revenueMap = new Dictionary<string, decimal>();
            var orderCountMap = new Dictionary<string, int>();

            decimal periodTotalRevenue = 0;
            int periodCompletedOrders = 0;

            foreach (DataRow r in dtDaily.Rows)
            {
                DateTime d = Convert.ToDateTime(r["Ngay"]);
                string key = d.ToString("yyyy-MM-dd");
                decimal rev = r["DoanhThu"] != DBNull.Value ? Convert.ToDecimal(r["DoanhThu"]) : 0;
                int cnt = r["SoDon"] != DBNull.Value ? Convert.ToInt32(r["SoDon"]) : 0;

                revenueMap[key] = rev;
                orderCountMap[key] = cnt;
                periodTotalRevenue += rev;
                periodCompletedOrders += cnt;
            }

            var labels = new List<string>();
            var fullDates = new List<string>();
            var values = new List<decimal>();
            var printRows = new List<object>();

            bool isMonthView = SelectedPeriod == "THIS_MONTH" || SelectedPeriod == "LAST_MONTH";

            for (DateTime day = startDate; day <= endDate; day = day.AddDays(1))
            {
                string key = day.ToString("yyyy-MM-dd");
                decimal rev = revenueMap.ContainsKey(key) ? revenueMap[key] : 0;
                int cnt = orderCountMap.ContainsKey(key) ? orderCountMap[key] : 0;

                labels.Add(isMonthView ? day.ToString("%d") : day.ToString("dd/MM"));
                fullDates.Add(day.ToString("dd/MM/yyyy"));
                values.Add(rev);

                printRows.Add(new
                {
                    NgayHienThi = day.ToString("dd/MM/yyyy"),
                    SoDon = cnt,
                    DoanhThu = rev
                });
            }

            var serializer = new JavaScriptSerializer();
            ChartLabelsJson = serializer.Serialize(labels);
            ChartFullDatesJson = serializer.Serialize(fullDates);
            ChartDataJson = serializer.Serialize(values);

            rptPrintDailyRevenue.DataSource = printRows;
            rptPrintDailyRevenue.DataBind();

            string sqlStatus = @"
                SELECT TrangThaiDonHang, COUNT(*) AS SoLuong
                FROM DonHang
                WHERE NgayTao >= @StartDate
                  AND NgayTao < @EndExclusive
                GROUP BY TrangThaiDonHang";

            SqlParameter[] pStatus = new SqlParameter[]
            {
                new SqlParameter("@StartDate", startDate),
                new SqlParameter("@EndExclusive", endExclusive)
            };

            DataTable dtStatus = DatabaseHelper.ExecuteQuery(sqlStatus, pStatus);

            int cntCompleted = 0;
            int cntProcessing = 0;
            int cntPending = 0;
            int cntCancelled = 0;

            foreach (DataRow r in dtStatus.Rows)
            {
                string st = r["TrangThaiDonHang"].ToString();
                int qty = Convert.ToInt32(r["SoLuong"]);

                if (st == "HOAN_TAT") cntCompleted += qty;
                else if (st == "DANG_CAM_HOA" || st == "DANG_GIAO") cntProcessing += qty;
                else if (st == "CHO_XAC_NHAN") cntPending += qty;
                else if (st == "DA_HUY") cntCancelled += qty;
            }

            litCountCompleted.Text = cntCompleted.ToString();
            litCountProcessing.Text = cntProcessing.ToString();
            litCountPending.Text = cntPending.ToString();
            litCountCancelled.Text = cntCancelled.ToString();

            StatusChartDataJson = serializer.Serialize(new int[] { cntCompleted, cntProcessing, cntPending, cntCancelled });

            decimal avgOrder = periodCompletedOrders > 0 ? (periodTotalRevenue / periodCompletedOrders) : 0;

            litRevenue.Text = string.Format("{0:#,##0} đ", periodTotalRevenue);
            litCompletedPeriodOrders.Text = periodCompletedOrders.ToString();
            litAvgOrderValue.Text = string.Format("{0:#,##0} đ", avgOrder);

            litPrintRevenue.Text = string.Format("{0:#,##0} đ", periodTotalRevenue);
            litPrintCompleted.Text = cntCompleted.ToString();
            litPrintCancelled.Text = cntCancelled.ToString();
            litPrintAvgOrder.Text = string.Format("{0:#,##0} đ", avgOrder);
        }

        // thống kê bó hoa bán chạy
        private void LoadTopFlowers()
        {
            string sqlTopFlowers = @"
                SELECT TOP 5 
                    bh.MaBoHoa,
                    bh.TenBoHoa,
                    bh.HinhAnhChinh,
                    dm.TenDanhMuc,
                    SUM(ct.SoLuong) AS TongSoLuongBan,
                    SUM(ct.ThanhTien) AS TongDoanhThuHoa
                FROM ChiTietDonHang ct
                INNER JOIN DonHang dh ON ct.MaDonHang = dh.MaDonHang
                INNER JOIN BoHoa bh ON ct.MaBoHoa = bh.MaBoHoa
                LEFT JOIN DanhMuc dm ON bh.MaDanhMuc = dm.MaDanhMuc
                WHERE dh.TrangThaiDonHang = 'HOAN_TAT'
                GROUP BY bh.MaBoHoa, bh.TenBoHoa, bh.HinhAnhChinh, dm.TenDanhMuc
                ORDER BY TongSoLuongBan DESC";

            var topFlowers = DatabaseHelper.ExecuteQuery(sqlTopFlowers);
            rptTopFlowers.DataSource = topFlowers;
            rptTopFlowers.DataBind();

            rptPrintTopFlowers.DataSource = topFlowers;
            rptPrintTopFlowers.DataBind();
        }

        // thống kê danh mục bán chạy
        private void LoadTopCategories()
        {
            string sqlCategory = @"
                SELECT 
                    ISNULL(dm.TenDanhMuc, N'Khác') AS TenDanhMuc,
                    ISNULL(SUM(ct.SoLuong), 0) AS TongSoLuong,
                    ISNULL(SUM(ct.ThanhTien), 0) AS DoanhThuDanhMuc
                FROM DanhMuc dm
                INNER JOIN BoHoa bh ON dm.MaDanhMuc = bh.MaDanhMuc
                INNER JOIN ChiTietDonHang ct ON bh.MaBoHoa = ct.MaBoHoa
                INNER JOIN DonHang dh ON ct.MaDonHang = dh.MaDonHang
                WHERE dh.TrangThaiDonHang = 'HOAN_TAT'
                GROUP BY dm.TenDanhMuc
                ORDER BY DoanhThuDanhMuc DESC";

            DataTable dtCat = DatabaseHelper.ExecuteQuery(sqlCategory);

            decimal maxCatRev = 0;
            foreach (DataRow r in dtCat.Rows)
            {
                decimal rev = r["DoanhThuDanhMuc"] != DBNull.Value ? Convert.ToDecimal(r["DoanhThuDanhMuc"]) : 0;
                if (rev > maxCatRev) maxCatRev = rev;
            }

            decimal baseRevenue = allTimeRevenue;
            if (baseRevenue <= 0)
            {
                foreach (DataRow r in dtCat.Rows)
                {
                    baseRevenue += r["DoanhThuDanhMuc"] != DBNull.Value ? Convert.ToDecimal(r["DoanhThuDanhMuc"]) : 0;
                }
            }

            var top5Cat = new List<object>();
            int limit = Math.Min(5, dtCat.Rows.Count);

            for (int i = 0; i < limit; i++)
            {
                DataRow r = dtCat.Rows[i];
                decimal rev = r["DoanhThuDanhMuc"] != DBNull.Value ? Convert.ToDecimal(r["DoanhThuDanhMuc"]) : 0;
                int qty = r["TongSoLuong"] != DBNull.Value ? Convert.ToInt32(r["TongSoLuong"]) : 0;

                decimal pct = baseRevenue > 0 ? Math.Round((rev / baseRevenue) * 100, 1) : 0;
                int barWidth = maxCatRev > 0 ? (int)Math.Max(8, Math.Round((rev / maxCatRev) * 100)) : 0;

                top5Cat.Add(new
                {
                    TenDanhMuc = r["TenDanhMuc"].ToString(),
                    TongSoLuong = qty,
                    DoanhThuDanhMuc = rev,
                    TyLePhanTram = pct.ToString("0.#"),
                    DoRongThanh = barWidth
                });
            }

            rptTopCategories.DataSource = top5Cat;
            rptTopCategories.DataBind();
        }

        // tải danh sách đơn hàng gần đây
        private void LoadRecentOrders()
        {
            var orders = donHangDAL.GetAll("ALL");
            if (orders.Count > 5)
            {
                orders = orders.GetRange(0, 5);
            }
            gvRecentOrders.DataSource = orders;
            gvRecentOrders.DataBind();
        }
    }
}