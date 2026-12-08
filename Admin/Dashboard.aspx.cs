using System;
using System.Collections.Generic;
using System.Data;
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
        private NguoiDungDAL nguoiDungDAL = new NguoiDungDAL();

        public string ChartLabelsJson = "[]";
        public string ChartDataJson = "[]";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStats();
                LoadRecentOrders();
                LoadChartData();
            }
        }

        private void LoadStats()
        {
            DataTable dtStats = donHangDAL.GetDashboardStats();
            if (dtStats.Rows.Count > 0)
            {
                DataRow r = dtStats.Rows[0];
                litPendingOrders.Text = r["DonChoXacNhan"].ToString();
                litTotalUsers.Text = r["TongKhachHang"].ToString();
                decimal totalRev = Convert.ToDecimal(r["TongDoanhThuToanShop"]);
                litRevenue.Text = string.Format("{0:#,##0} đ", totalRev);
            }

            var allBouquets = boHoaDAL.GetAll();
            litTotalFlowers.Text = allBouquets.Count.ToString();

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
                WHERE dh.TrangThaiDonHang <> 'DA_HUY'
                GROUP BY bh.MaBoHoa, bh.TenBoHoa, bh.HinhAnhChinh, dm.TenDanhMuc
                ORDER BY TongSoLuongBan DESC";

            var topFlowers = DatabaseHelper.ExecuteQuery(sqlTopFlowers);
            rptTopFlowers.DataSource = topFlowers;
            rptTopFlowers.DataBind();
        }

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

        private void LoadChartData()
        {
            DataTable dt = donHangDAL.GetRevenue7Days();
            var revenueByDate = new Dictionary<string, decimal>();

            foreach (DataRow r in dt.Rows)
            {
                DateTime d = Convert.ToDateTime(r["Ngay"]);
                string key = d.ToString("dd/MM");
                decimal val = r["DoanhThu"] != DBNull.Value ? Convert.ToDecimal(r["DoanhThu"]) : 0;
                revenueByDate[key] = val;
            }

            var labels = new List<string>();
            var data = new List<decimal>();

            for (int i = 6; i >= 0; i--)
            {
                DateTime day = DateTime.Today.AddDays(-i);
                string key = day.ToString("dd/MM");
                decimal amount = revenueByDate.ContainsKey(key) ? revenueByDate[key] : 0;

                labels.Add(key);
                data.Add(amount);
            }

            var serializer = new JavaScriptSerializer();
            ChartLabelsJson = serializer.Serialize(labels);
            ChartDataJson = serializer.Serialize(data);
        }
    }
}