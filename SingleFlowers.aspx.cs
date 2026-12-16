using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using HuynhTramFlowers.Data;

namespace HuynhTramFlowers
{
    public partial class SingleFlowers : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string q = Request.QueryString["q"];
                if (!string.IsNullOrWhiteSpace(q))
                {
                    txtSearchKeyword.Text = q.Trim();
                }
                LoadSingleFlowers(txtSearchKeyword.Text.Trim());
            }
        }

        // tải danh sách loài hoa
        private void LoadSingleFlowers(string keyword)
        {
            string sql = @"
                SELECT 
                    MaLoaiHoa,
                    TenLoaiHoa,
                    TenKhoaHoc,
                    YNghia,
                    MauSacChinh,
                    HuongDanBaoQuanRieng,
                    HinhAnh
                FROM LoaiHoa
                WHERE 1 = 1";

            var parameters = new List<SqlParameter>();

            if (!string.IsNullOrWhiteSpace(keyword))
            {
                sql += " AND TenLoaiHoa LIKE @Keyword";
                parameters.Add(new SqlParameter("@Keyword", "%" + keyword.Trim() + "%"));
            }

            sql += " ORDER BY TenLoaiHoa ASC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, parameters.ToArray());

            rptSingleFlowers.DataSource = dt;
            rptSingleFlowers.DataBind();

            bool hasFilter = !string.IsNullOrWhiteSpace(keyword);
            btnResetSearch.Visible = hasFilter;
            pnlEmptyState.Visible = (dt.Rows.Count == 0);

            if (hasFilter)
            {
                litResultSummary.Text = string.Format("Tìm thấy <strong>{0}</strong> loài hoa cho từ khóa \"<strong>{1}</strong>\"", dt.Rows.Count, Server.HtmlEncode(keyword));
            }
            else
            {
                litResultSummary.Text = string.Format("Hiển thị tất cả <strong>{0}</strong> loài hoa tươi tuyển chọn", dt.Rows.Count);
            }
        }

        // tìm kiếm loài hoa
        protected void btnSearchFlower_Click(object sender, EventArgs e)
        {
            LoadSingleFlowers(txtSearchKeyword.Text.Trim());
        }

        // đặt lại tìm kiếm loài hoa
        protected void btnResetSearch_Click(object sender, EventArgs e)
        {
            txtSearchKeyword.Text = string.Empty;
            LoadSingleFlowers(string.Empty);
        }
    }
}