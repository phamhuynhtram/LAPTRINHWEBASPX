using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Data
{
    public class BaiVietDAL
    {
        public List<BaiViet> GetAll(int? maLoaiHoa = null)
        {
            var list = new List<BaiViet>();
            string sql = @"
                SELECT bv.*, lh.TenLoaiHoa 
                FROM BaiViet_MeoChamSoc bv
                LEFT JOIN LoaiHoa lh ON bv.MaLoaiHoa = lh.MaLoaiHoa";

            var cmdParams = new List<SqlParameter>();
            if (maLoaiHoa.HasValue && maLoaiHoa.Value > 0)
            {
                sql += " WHERE bv.MaLoaiHoa = @MaLoaiHoa";
                cmdParams.Add(new SqlParameter("@MaLoaiHoa", maLoaiHoa.Value));
            }
            sql += " ORDER BY bv.MaBaiViet DESC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, cmdParams.ToArray());
            foreach (DataRow r in dt.Rows)
            {
                list.Add(new BaiViet
                {
                    MaBaiViet = Convert.ToInt32(r["MaBaiViet"]),
                    TieuDe = r["TieuDe"].ToString(),
                    Slug = r["Slug"].ToString(),
                    MaLoaiHoa = r["MaLoaiHoa"] != DBNull.Value ? (int?)Convert.ToInt32(r["MaLoaiHoa"]) : null,
                    TenLoaiHoa = r["TenLoaiHoa"] != DBNull.Value ? r["TenLoaiHoa"].ToString() : "Mẹo chung",
                    TomTat = r["TomTat"].ToString(),
                    NoiDung = r["NoiDung"].ToString(),
                    HinhAnh = r["HinhAnh"].ToString(),
                    LuotXem = Convert.ToInt32(r["LuotXem"]),
                    NgayTao = Convert.ToDateTime(r["NgayTao"])
                });
            }
            return list;
        }

        public BaiViet GetBySlug(string slug)
        {
            string sql = @"
                SELECT bv.*, lh.TenLoaiHoa 
                FROM BaiViet_MeoChamSoc bv
                LEFT JOIN LoaiHoa lh ON bv.MaLoaiHoa = lh.MaLoaiHoa
                WHERE bv.Slug = @Slug";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@Slug", slug));
            if (dt.Rows.Count == 0) return null;
            DataRow r = dt.Rows[0];

            DatabaseHelper.ExecuteNonQuery("UPDATE BaiViet_MeoChamSoc SET LuotXem = LuotXem + 1 WHERE Slug = @Slug", new SqlParameter("@Slug", slug));

            return new BaiViet
            {
                MaBaiViet = Convert.ToInt32(r["MaBaiViet"]),
                TieuDe = r["TieuDe"].ToString(),
                Slug = r["Slug"].ToString(),
                MaLoaiHoa = r["MaLoaiHoa"] != DBNull.Value ? (int?)Convert.ToInt32(r["MaLoaiHoa"]) : null,
                TenLoaiHoa = r["TenLoaiHoa"] != DBNull.Value ? r["TenLoaiHoa"].ToString() : "Mẹo chung",
                TomTat = r["TomTat"].ToString(),
                NoiDung = r["NoiDung"].ToString(),
                HinhAnh = r["HinhAnh"].ToString(),
                LuotXem = Convert.ToInt32(r["LuotXem"]) + 1,
                NgayTao = Convert.ToDateTime(r["NgayTao"])
            };
        }
    }
}
