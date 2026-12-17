using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Data
{
    public class GocTroChuyenDAL
    {
        private void EnsureLikeTable(SqlConnection conn)
        {
            string sql = @"
                IF OBJECT_ID('dbo.LuotThichBaiDang', 'U') IS NULL
                BEGIN
                    CREATE TABLE dbo.LuotThichBaiDang (
                        MaLuotThich INT IDENTITY(1,1) PRIMARY KEY,
                        MaBaiDang INT NOT NULL,
                        MaNguoiDung INT NOT NULL,
                        NgayThich DATETIME NOT NULL DEFAULT DATEADD(HOUR, 7, GETUTCDATE()),
                        CONSTRAINT UQ_LuotThichBaiDang_Post_User UNIQUE (MaBaiDang, MaNguoiDung)
                    );
                END";
            using (var cmd = new SqlCommand(sql, conn))
            {
                cmd.ExecuteNonQuery();
            }
        }

        // lấy danh sách bài đăng đã duyệt
        public List<BaiDang> GetAllApproved(int currentUserId = 0)
        {
            var list = new List<BaiDang>();
            using (var conn = DatabaseHelper.GetConnection())
            {
                EnsureLikeTable(conn);
            }

            string sql = @"
                SELECT bd.*, nd.HoTen AS TenNguoiDang, nd.AnhDaiDien AS AnhNguoiDang,
                       CASE WHEN @UserId > 0 AND EXISTS (
                           SELECT 1 FROM dbo.LuotThichBaiDang lt WHERE lt.MaBaiDang = bd.MaBaiDang AND lt.MaNguoiDung = @UserId
                       ) THEN 1 ELSE 0 END AS DaThich
                FROM BaiDang_GocTroChuyen bd
                INNER JOIN NguoiDung nd ON bd.MaNguoiDung = nd.MaNguoiDung
                WHERE bd.TrangThaiDuyet = 1
                ORDER BY bd.NgayTao DESC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@UserId", currentUserId));
            foreach (DataRow r in dt.Rows)
            {
                var p = MapRowToPost(r);
                p.DanhSachBinhLuan = GetComments(p.MaBaiDang);
                list.Add(p);
            }
            return list;
        }

        // lấy tất cả bài đăng cho quản trị
        public List<BaiDang> GetAllAdmin()
        {
            var list = new List<BaiDang>();
            string sql = @"
                SELECT bd.*, nd.HoTen AS TenNguoiDang, nd.AnhDaiDien AS AnhNguoiDang
                FROM BaiDang_GocTroChuyen bd
                INNER JOIN NguoiDung nd ON bd.MaNguoiDung = nd.MaNguoiDung
                ORDER BY bd.NgayTao DESC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql);
            foreach (DataRow r in dt.Rows)
            {
                list.Add(MapRowToPost(r));
            }
            return list;
        }

        // lấy bài đăng theo mã
        public BaiDang GetById(int id)
        {
            string sql = @"
                SELECT bd.*, nd.HoTen AS TenNguoiDang, nd.AnhDaiDien AS AnhNguoiDang
                FROM BaiDang_GocTroChuyen bd
                INNER JOIN NguoiDung nd ON bd.MaNguoiDung = nd.MaNguoiDung
                WHERE bd.MaBaiDang = @Id";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@Id", id));
            if (dt.Rows.Count == 0) return null;
            return MapRowToPost(dt.Rows[0]);
        }

        // thêm bài đăng mới
        public int InsertPost(BaiDang p)
        {
            string sql = @"
                INSERT INTO BaiDang_GocTroChuyen (MaNguoiDung, TieuDe, NoiDung, HinhAnh, TrangThaiDuyet, NgayTao)
                VALUES (@UserId, @Title, @Content, @Img, 1, DATEADD(HOUR, 7, GETUTCDATE()));
                SELECT SCOPE_IDENTITY();";

            object newId = DatabaseHelper.ExecuteScalar(sql,
                new SqlParameter("@UserId", p.MaNguoiDung),
                new SqlParameter("@Title", p.TieuDe),
                new SqlParameter("@Content", p.NoiDung),
                new SqlParameter("@Img", (object)p.HinhAnh ?? DBNull.Value)
            );
            return Convert.ToInt32(newId);
        }

        // duyệt hoặc ẩn bài đăng
        public bool ApprovePost(int id, bool approve)
        {
            string sql = "UPDATE BaiDang_GocTroChuyen SET TrangThaiDuyet = @Approve WHERE MaBaiDang = @Id";
            return DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Approve", approve),
                new SqlParameter("@Id", id)) > 0;
        }

        // xóa bài đăng và bình luận
        public bool DeletePost(int id)
        {
            DatabaseHelper.ExecuteNonQuery("IF OBJECT_ID('dbo.LuotThichBaiDang', 'U') IS NOT NULL DELETE FROM dbo.LuotThichBaiDang WHERE MaBaiDang = @Id", new SqlParameter("@Id", id));
            DatabaseHelper.ExecuteNonQuery("DELETE FROM BinhLuan WHERE MaBaiDang = @Id", new SqlParameter("@Id", id));
            string sql = "DELETE FROM BaiDang_GocTroChuyen WHERE MaBaiDang = @Id";
            return DatabaseHelper.ExecuteNonQuery(sql, new SqlParameter("@Id", id)) > 0;
        }

        // tăng lượt thích bài đăng
        public bool LikePost(int id)
        {
            string sql = "UPDATE BaiDang_GocTroChuyen SET SoLuotThich = SoLuotThich + 1 WHERE MaBaiDang = @Id";
            return DatabaseHelper.ExecuteNonQuery(sql, new SqlParameter("@Id", id)) > 0;
        }

        public bool LikePostOnce(int postId, int userId)
        {
            if (postId <= 0 || userId <= 0) return false;

            using (var conn = DatabaseHelper.GetConnection())
            {
                EnsureLikeTable(conn);
                using (var trans = conn.BeginTransaction())
                {
                    try
                    {
                        var cmdCheck = new SqlCommand(
                            "SELECT COUNT(1) FROM dbo.LuotThichBaiDang WITH (UPDLOCK, HOLDLOCK) WHERE MaBaiDang = @PostId AND MaNguoiDung = @UserId",
                            conn, trans);
                        cmdCheck.Parameters.AddWithValue("@PostId", postId);
                        cmdCheck.Parameters.AddWithValue("@UserId", userId);
                        int exists = Convert.ToInt32(cmdCheck.ExecuteScalar());
                        if (exists > 0)
                        {
                            trans.Rollback();
                            return false;
                        }

                        var cmdInsert = new SqlCommand(
                            "INSERT INTO dbo.LuotThichBaiDang (MaBaiDang, MaNguoiDung) VALUES (@PostId, @UserId)",
                            conn, trans);
                        cmdInsert.Parameters.AddWithValue("@PostId", postId);
                        cmdInsert.Parameters.AddWithValue("@UserId", userId);
                        cmdInsert.ExecuteNonQuery();

                        var cmdUpdate = new SqlCommand(
                            "UPDATE BaiDang_GocTroChuyen SET SoLuotThich = ISNULL(SoLuotThich, 0) + 1 WHERE MaBaiDang = @PostId",
                            conn, trans);
                        cmdUpdate.Parameters.AddWithValue("@PostId", postId);
                        cmdUpdate.ExecuteNonQuery();

                        trans.Commit();
                        return true;
                    }
                    catch (SqlException ex)
                    {
                        trans.Rollback();
                        if (ex.Number == 2627 || ex.Number == 2601)
                        {
                            return false;
                        }
                        throw;
                    }
                    catch
                    {
                        trans.Rollback();
                        throw;
                    }
                }
            }
        }

        // lấy danh sách bình luận bài đăng
        public List<BinhLuan> GetComments(int postId)
        {
            var list = new List<BinhLuan>();
            string sql = @"
                SELECT bl.*, nd.HoTen AS TenNguoiBinhLuan
                FROM BinhLuan bl
                INNER JOIN NguoiDung nd ON bl.MaNguoiDung = nd.MaNguoiDung
                WHERE bl.MaBaiDang = @PostId
                ORDER BY bl.NgayBinhLuan ASC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@PostId", postId));
            foreach (DataRow r in dt.Rows)
            {
                list.Add(new BinhLuan
                {
                    MaBinhLuan = Convert.ToInt32(r["MaBinhLuan"]),
                    MaBaiDang = Convert.ToInt32(r["MaBaiDang"]),
                    MaNguoiDung = Convert.ToInt32(r["MaNguoiDung"]),
                    TenNguoiBinhLuan = r["TenNguoiBinhLuan"].ToString(),
                    NoiDung = r["NoiDung"].ToString(),
                    NgayBinhLuan = Convert.ToDateTime(r["NgayBinhLuan"])
                });
            }
            return list;
        }

        // thêm bình luận vào bài đăng
        public int AddComment(int postId, int userId, string content)
        {
            string sql = @"
                INSERT INTO BinhLuan (MaBaiDang, MaNguoiDung, NoiDung, NgayBinhLuan)
                VALUES (@PostId, @UserId, @Content, DATEADD(HOUR, 7, GETUTCDATE()));
                SELECT SCOPE_IDENTITY();";

            object newId = DatabaseHelper.ExecuteScalar(sql,
                new SqlParameter("@PostId", postId),
                new SqlParameter("@UserId", userId),
                new SqlParameter("@Content", content)
            );
            return Convert.ToInt32(newId);
        }

        private BaiDang MapRowToPost(DataRow r)
        {
            return new BaiDang
            {
                MaBaiDang = Convert.ToInt32(r["MaBaiDang"]),
                MaNguoiDung = Convert.ToInt32(r["MaNguoiDung"]),
                TenNguoiDang = r["TenNguoiDang"].ToString(),
                AnhNguoiDang = r["AnhNguoiDang"] != DBNull.Value ? r["AnhNguoiDang"].ToString() : "/Content/images/user-default.png",
                TieuDe = r["TieuDe"].ToString(),
                NoiDung = r["NoiDung"].ToString(),
                HinhAnh = r["HinhAnh"] != DBNull.Value ? r["HinhAnh"].ToString() : "",
                SoLuotThich = Convert.ToInt32(r["SoLuotThich"]),
                DaThich = r.Table.Columns.Contains("DaThich") && r["DaThich"] != DBNull.Value && Convert.ToInt32(r["DaThich"]) == 1,
                TrangThaiDuyet = Convert.ToBoolean(r["TrangThaiDuyet"]),
                NgayTao = Convert.ToDateTime(r["NgayTao"])
            };
        }
    }
}