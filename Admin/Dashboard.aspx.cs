using System;
using System.Collections.Generic;
using System.Data;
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

            var topFlowers = DatabaseHelper.ExecuteQuery("EXEC sp_TopHoaBanChay 5");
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
            var labels = new List<string>();
            var data = new List<string>();

            if (dt.Rows.Count == 0)
            {
                // Dữ liệu mẫu minh họa 7 ngày
                labels.Add("'12/11'"); data.Add("1200000");
                labels.Add("'13/11'"); data.Add("890000");
                labels.Add("'14/11'"); data.Add("2400000");
                labels.Add("'15/11'"); data.Add("809100");
                labels.Add("'16/11'"); data.Add("877650");
                labels.Add("'17/11'"); data.Add("1009000");
                labels.Add("'18/11'"); data.Add("1410000");
            }
            else
            {
                foreach (DataRow r in dt.Rows)
                {
                    DateTime d = Convert.ToDateTime(r["Ngay"]);
                    labels.Add("'" + d.ToString("dd/MM") + "'");
                    data.Add(Convert.ToDecimal(r["DoanhThu"]).ToString());
                }
            }

            ChartLabelsJson = "[" + string.Join(",", labels.ToArray()) + "]";
            ChartDataJson = "[" + string.Join(",", data.ToArray()) + "]";
        }
    }
}
