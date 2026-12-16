using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Data
{
    public class LoaiHoaDAL
    {
        // lấy danh sách loài hoa
        public List<LoaiHoa> GetAll()
        {
            var list = new List<LoaiHoa>();
            string sql = "SELECT * FROM LoaiHoa ORDER BY MaLoaiHoa ASC";
            DataTable dt = DatabaseHelper.ExecuteQuery(sql);
            foreach (DataRow r in dt.Rows)
            {
                list.Add(new LoaiHoa
                {
                    MaLoaiHoa = Convert.ToInt32(r["MaLoaiHoa"]),
                    TenLoaiHoa = r["TenLoaiHoa"].ToString(),
                    TenKhoaHoc = r["TenKhoaHoc"] != DBNull.Value ? r["TenKhoaHoc"].ToString() : "",
                    YNghia = r["YNghia"].ToString(),
                    MauSacChinh = r["MauSacChinh"] != DBNull.Value ? r["MauSacChinh"].ToString() : "",
                    HuongDanBaoQuanRieng = r["HuongDanBaoQuanRieng"] != DBNull.Value ? r["HuongDanBaoQuanRieng"].ToString() : "",
                    HinhAnh = r["HinhAnh"] != DBNull.Value ? r["HinhAnh"].ToString() : ""
                });
            }
            return list;
        }

        // lấy loài hoa theo mã
        public LoaiHoa GetById(int id)
        {
            string sql = "SELECT * FROM LoaiHoa WHERE MaLoaiHoa = @Id";
            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@Id", id));
            if (dt.Rows.Count == 0) return null;
            DataRow r = dt.Rows[0];
            return new LoaiHoa
            {
                MaLoaiHoa = Convert.ToInt32(r["MaLoaiHoa"]),
                TenLoaiHoa = r["TenLoaiHoa"].ToString(),
                TenKhoaHoc = r["TenKhoaHoc"] != DBNull.Value ? r["TenKhoaHoc"].ToString() : "",
                YNghia = r["YNghia"].ToString(),
                MauSacChinh = r["MauSacChinh"] != DBNull.Value ? r["MauSacChinh"].ToString() : "",
                HuongDanBaoQuanRieng = r["HuongDanBaoQuanRieng"] != DBNull.Value ? r["HuongDanBaoQuanRieng"].ToString() : "",
                HinhAnh = r["HinhAnh"] != DBNull.Value ? r["HinhAnh"].ToString() : ""
            };
        }

        // thêm loài hoa mới
        public int Insert(LoaiHoa l)
        {
            string sql = @"
                INSERT INTO LoaiHoa (TenLoaiHoa, TenKhoaHoc, YNghia, MauSacChinh, HuongDanBaoQuanRieng, HinhAnh)
                VALUES (@Ten, @KhoaHoc, @YNghia, @MauSac, @BaoQuan, @HinhAnh);
                SELECT SCOPE_IDENTITY();";

            object newId = DatabaseHelper.ExecuteScalar(sql,
                new SqlParameter("@Ten", l.TenLoaiHoa),
                new SqlParameter("@KhoaHoc", (object)l.TenKhoaHoc ?? DBNull.Value),
                new SqlParameter("@YNghia", l.YNghia),
                new SqlParameter("@MauSac", (object)l.MauSacChinh ?? DBNull.Value),
                new SqlParameter("@BaoQuan", (object)l.HuongDanBaoQuanRieng ?? DBNull.Value),
                new SqlParameter("@HinhAnh", (object)l.HinhAnh ?? DBNull.Value)
            );
            return Convert.ToInt32(newId);
        }

        // cập nhật thông tin loài hoa
        public bool Update(LoaiHoa l)
        {
            string sql = @"
                UPDATE LoaiHoa SET
                    TenLoaiHoa = @Ten,
                    TenKhoaHoc = @KhoaHoc,
                    YNghia = @YNghia,
                    MauSacChinh = @MauSac,
                    HuongDanBaoQuanRieng = @BaoQuan,
                    HinhAnh = @HinhAnh
                WHERE MaLoaiHoa = @Id";

            return DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Id", l.MaLoaiHoa),
                new SqlParameter("@Ten", l.TenLoaiHoa),
                new SqlParameter("@KhoaHoc", (object)l.TenKhoaHoc ?? DBNull.Value),
                new SqlParameter("@YNghia", l.YNghia),
                new SqlParameter("@MauSac", (object)l.MauSacChinh ?? DBNull.Value),
                new SqlParameter("@BaoQuan", (object)l.HuongDanBaoQuanRieng ?? DBNull.Value),
                new SqlParameter("@HinhAnh", (object)l.HinhAnh ?? DBNull.Value)
            ) > 0;
        }

        // xóa loài hoa
        public bool Delete(int id)
        {
            string checkSql = "SELECT COUNT(*) FROM BoHoa_LoaiHoa WHERE MaLoaiHoa = @Id";
            int count = Convert.ToInt32(DatabaseHelper.ExecuteScalar(checkSql, new SqlParameter("@Id", id)));
            if (count > 0) return false;

            string sql = "DELETE FROM LoaiHoa WHERE MaLoaiHoa = @Id";
            return DatabaseHelper.ExecuteNonQuery(sql, new SqlParameter("@Id", id)) > 0;
        }
    }
}