using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Data
{
    public class BaiVietDAL
    {
        // lấy danh sách bài viết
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
                list.Add(MapRow(r));
            }
            return list;
        }

        // lấy bài viết theo mã
        public BaiViet GetById(int id)
        {
            string sql = @"
                SELECT bv.*, lh.TenLoaiHoa 
                FROM BaiViet_MeoChamSoc bv
                LEFT JOIN LoaiHoa lh ON bv.MaLoaiHoa = lh.MaLoaiHoa
                WHERE bv.MaBaiViet = @Id";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@Id", id));
            if (dt.Rows.Count == 0) return null;
            return MapRow(dt.Rows[0]);
        }

        // lấy bài viết theo slug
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

            var bv = MapRow(r);
            bv.LuotXem += 1;
            return bv;
        }

        // tăng lượt xem bài viết
        public int TangLuotXem(int id)
        {
            DatabaseHelper.ExecuteNonQuery(
                "UPDATE BaiViet_MeoChamSoc SET LuotXem = ISNULL(LuotXem, 0) + 1 WHERE MaBaiViet = @Id",
                new SqlParameter("@Id", id)
            );

            DataTable dt = DatabaseHelper.ExecuteQuery(
                "SELECT LuotXem FROM BaiViet_MeoChamSoc WHERE MaBaiViet = @Id",
                new SqlParameter("@Id", id)
            );

            if (dt.Rows.Count > 0 && dt.Rows[0]["LuotXem"] != DBNull.Value)
            {
                return Convert.ToInt32(dt.Rows[0]["LuotXem"]);
            }
            return 0;
        }

        // thêm bài viết mới
        public void Insert(BaiViet bv)
        {
            string sql = @"INSERT INTO BaiViet_MeoChamSoc (TieuDe, Slug, MaLoaiHoa, TomTat, NoiDung, HinhAnh, LuotXem, NgayTao)
                           VALUES (@TieuDe, @Slug, @MaLoaiHoa, @TomTat, @NoiDung, @HinhAnh, 0, DATEADD(HOUR, 7, GETUTCDATE()))";

            DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@TieuDe", bv.TieuDe),
                new SqlParameter("@Slug", bv.Slug),
                new SqlParameter("@MaLoaiHoa", bv.MaLoaiHoa.HasValue ? (object)bv.MaLoaiHoa.Value : DBNull.Value),
                new SqlParameter("@TomTat", bv.TomTat ?? ""),
                new SqlParameter("@NoiDung", bv.NoiDung ?? ""),
                new SqlParameter("@HinhAnh", bv.HinhAnh ?? "/Content/images/article-default.jpg")
            );
        }

        // cập nhật bài viết
        public void Update(BaiViet bv)
        {
            string sql = @"UPDATE BaiViet_MeoChamSoc 
                           SET TieuDe = @TieuDe, Slug = @Slug, MaLoaiHoa = @MaLoaiHoa, 
                               TomTat = @TomTat, NoiDung = @NoiDung, HinhAnh = @HinhAnh
                           WHERE MaBaiViet = @Id";

            DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Id", bv.MaBaiViet),
                new SqlParameter("@TieuDe", bv.TieuDe),
                new SqlParameter("@Slug", bv.Slug),
                new SqlParameter("@MaLoaiHoa", bv.MaLoaiHoa.HasValue ? (object)bv.MaLoaiHoa.Value : DBNull.Value),
                new SqlParameter("@TomTat", bv.TomTat ?? ""),
                new SqlParameter("@NoiDung", bv.NoiDung ?? ""),
                new SqlParameter("@HinhAnh", bv.HinhAnh ?? "/Content/images/article-default.jpg")
            );
        }

        // xóa bài viết
        public void Delete(int id)
        {
            string sql = "DELETE FROM BaiViet_MeoChamSoc WHERE MaBaiViet = @Id";
            DatabaseHelper.ExecuteNonQuery(sql, new SqlParameter("@Id", id));
        }

        // lấy danh sách loài hoa
        public DataTable GetAllFlowers()
        {
            return DatabaseHelper.ExecuteQuery("SELECT MaLoaiHoa, TenLoaiHoa FROM LoaiHoa ORDER BY TenLoaiHoa ASC");
        }

        private BaiViet MapRow(DataRow r)
        {
            return new BaiViet
            {
                MaBaiViet = Convert.ToInt32(r["MaBaiViet"]),
                TieuDe = r["TieuDe"].ToString(),
                Slug = r["Slug"].ToString(),
                MaLoaiHoa = r["MaLoaiHoa"] != DBNull.Value ? (int?)Convert.ToInt32(r["MaLoaiHoa"]) : null,
                TenLoaiHoa = r["TenLoaiHoa"] != DBNull.Value ? r["TenLoaiHoa"].ToString() : "Mẹo chung",
                TomTat = r["TomTat"] != DBNull.Value ? r["TomTat"].ToString() : "",
                NoiDung = r["NoiDung"] != DBNull.Value ? r["NoiDung"].ToString() : "",
                HinhAnh = r["HinhAnh"] != DBNull.Value ? r["HinhAnh"].ToString() : "/Content/images/article-default.jpg",
                LuotXem = Convert.ToInt32(r["LuotXem"]),
                NgayTao = Convert.ToDateTime(r["NgayTao"])
            };
        }
    }
}