using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Data
{
    public class DanhMucDAL
    {
        // lấy danh sách danh mục
        public List<DanhMuc> GetAll(bool onlyActive = true)
        {
            var list = new List<DanhMuc>();
            string sql = @"
                SELECT dm.*, COUNT(b.MaBoHoa) AS SoLuongBoHoa
                FROM DanhMuc dm
                LEFT JOIN BoHoa b ON dm.MaDanhMuc = b.MaDanhMuc AND b.DaXoa = 0
                WHERE (@OnlyActive = 0 OR dm.TrangThai = 1)
                GROUP BY dm.MaDanhMuc, dm.TenDanhMuc, dm.Slug, dm.MoTa, dm.HinhAnh, dm.ThuTu, dm.TrangThai
                ORDER BY dm.ThuTu ASC, dm.TenDanhMuc ASC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@OnlyActive", onlyActive));
            foreach (DataRow r in dt.Rows)
            {
                list.Add(new DanhMuc
                {
                    MaDanhMuc = Convert.ToInt32(r["MaDanhMuc"]),
                    TenDanhMuc = r["TenDanhMuc"].ToString(),
                    Slug = r["Slug"].ToString(),
                    MoTa = r["MoTa"] != DBNull.Value ? r["MoTa"].ToString() : "",
                    HinhAnh = r["HinhAnh"] != DBNull.Value ? r["HinhAnh"].ToString() : "",
                    ThuTu = Convert.ToInt32(r["ThuTu"]),
                    TrangThai = Convert.ToBoolean(r["TrangThai"]),
                    SoLuongBoHoa = Convert.ToInt32(r["SoLuongBoHoa"])
                });
            }
            return list;
        }

        // lấy danh mục theo mã
        public DanhMuc GetById(int id)
        {
            string sql = "SELECT * FROM DanhMuc WHERE MaDanhMuc = @Id";
            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@Id", id));
            if (dt.Rows.Count == 0) return null;
            DataRow r = dt.Rows[0];
            return new DanhMuc
            {
                MaDanhMuc = Convert.ToInt32(r["MaDanhMuc"]),
                TenDanhMuc = r["TenDanhMuc"].ToString(),
                Slug = r["Slug"].ToString(),
                MoTa = r["MoTa"] != DBNull.Value ? r["MoTa"].ToString() : "",
                HinhAnh = r["HinhAnh"] != DBNull.Value ? r["HinhAnh"].ToString() : "",
                ThuTu = Convert.ToInt32(r["ThuTu"]),
                TrangThai = Convert.ToBoolean(r["TrangThai"])
            };
        }

        // thêm danh mục mới
        public int Insert(DanhMuc d)
        {
            string sql = @"
                INSERT INTO DanhMuc (TenDanhMuc, Slug, MoTa, HinhAnh, ThuTu, TrangThai)
                VALUES (@Ten, @Slug, @MoTa, @HinhAnh, @ThuTu, @TrangThai);
                SELECT SCOPE_IDENTITY();";

            object newId = DatabaseHelper.ExecuteScalar(sql,
                new SqlParameter("@Ten", d.TenDanhMuc),
                new SqlParameter("@Slug", d.Slug),
                new SqlParameter("@MoTa", (object)d.MoTa ?? DBNull.Value),
                new SqlParameter("@HinhAnh", (object)d.HinhAnh ?? DBNull.Value),
                new SqlParameter("@ThuTu", d.ThuTu),
                new SqlParameter("@TrangThai", d.TrangThai)
            );
            return Convert.ToInt32(newId);
        }

        // cập nhật danh mục
        public bool Update(DanhMuc d)
        {
            string sql = @"
                UPDATE DanhMuc SET
                    TenDanhMuc = @Ten,
                    Slug = @Slug,
                    MoTa = @MoTa,
                    HinhAnh = @HinhAnh,
                    ThuTu = @ThuTu,
                    TrangThai = @TrangThai
                WHERE MaDanhMuc = @Id";

            return DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Id", d.MaDanhMuc),
                new SqlParameter("@Ten", d.TenDanhMuc),
                new SqlParameter("@Slug", d.Slug),
                new SqlParameter("@MoTa", (object)d.MoTa ?? DBNull.Value),
                new SqlParameter("@HinhAnh", (object)d.HinhAnh ?? DBNull.Value),
                new SqlParameter("@ThuTu", d.ThuTu),
                new SqlParameter("@TrangThai", d.TrangThai)
            ) > 0;
        }

        // xóa danh mục
        public bool Delete(int id)
        {
            string checkSql = "SELECT COUNT(*) FROM BoHoa WHERE MaDanhMuc = @Id AND DaXoa = 0";
            int count = Convert.ToInt32(DatabaseHelper.ExecuteScalar(checkSql, new SqlParameter("@Id", id)));
            if (count > 0) return false;

            string sql = "DELETE FROM DanhMuc WHERE MaDanhMuc = @Id";
            return DatabaseHelper.ExecuteNonQuery(sql, new SqlParameter("@Id", id)) > 0;
        }
    }
}
