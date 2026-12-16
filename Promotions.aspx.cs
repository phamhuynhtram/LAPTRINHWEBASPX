using System;
using System.Data;
using System.Web.UI;
using HuynhTramFlowers.Data;

namespace HuynhTramFlowers
{
    public partial class Promotions : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadVouchers();
            }
        }

        // tải danh sách mã giảm giá
        private void LoadVouchers()
        {
            string sql = @"
                SELECT 
                    MaGiamGia,
                    Code,
                    MoTa,
                    PhanTramGiam,
                    SoTienGiamToiDa,
                    DonHangToiThieu,
                    SoLuong,
                    DaDung,
                    CASE WHEN (SoLuong - DaDung) < 0 THEN 0 ELSE (SoLuong - DaDung) END AS SoLuongConLai,
                    NgayBatDau,
                    NgayKetThuc,
                    TrangThai
                FROM MaGiamGia
                WHERE TrangThai = 1 
                  AND NgayBatDau <= GETDATE()
                  AND NgayKetThuc >= GETDATE()
                ORDER BY NgayKetThuc ASC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql);
            rptVouchers.DataSource = dt;
            rptVouchers.DataBind();
        }
    }
}