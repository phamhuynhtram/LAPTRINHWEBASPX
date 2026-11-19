using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Data
{
    public class TinNhanDAL
    {
        public int SendMessage(TinNhan m)
        {
            string sql = @"
                INSERT INTO TinNhanHoTro (MaNguoiDung, HoTenKhach, SdtKhach, NoiDung)
                VALUES (@UserId, @Name, @Phone, @Content);
                SELECT SCOPE_IDENTITY();";

            object newId = DatabaseHelper.ExecuteScalar(sql,
                new SqlParameter("@UserId", (object)m.MaNguoiDung ?? DBNull.Value),
                new SqlParameter("@Name", m.HoTenKhach),
                new SqlParameter("@Phone", m.SdtKhach),
                new SqlParameter("@Content", m.NoiDung)
            );
            return Convert.ToInt32(newId);
        }

        public List<TinNhan> GetAll()
        {
            var list = new List<TinNhan>();
            string sql = "SELECT * FROM TinNhanHoTro ORDER BY NgayGui DESC";
            DataTable dt = DatabaseHelper.ExecuteQuery(sql);
            foreach (DataRow r in dt.Rows)
            {
                list.Add(new TinNhan
                {
                    MaTinNhan = Convert.ToInt32(r["MaTinNhan"]),
                    MaNguoiDung = r["MaNguoiDung"] != DBNull.Value ? (int?)Convert.ToInt32(r["MaNguoiDung"]) : null,
                    HoTenKhach = r["HoTenKhach"].ToString(),
                    SdtKhach = r["SdtKhach"].ToString(),
                    NoiDung = r["NoiDung"].ToString(),
                    PhiaShopTraLoi = r["PhiaShopTraLoi"] != DBNull.Value ? r["PhiaShopTraLoi"].ToString() : "",
                    DaXem = Convert.ToBoolean(r["DaXem"]),
                    NgayGui = Convert.ToDateTime(r["NgayGui"])
                });
            }
            return list;
        }

        public bool Reply(int id, string reply)
        {
            string sql = "UPDATE TinNhanHoTro SET PhiaShopTraLoi = @Reply, DaXem = 1 WHERE MaTinNhan = @Id";
            return DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Reply", reply),
                new SqlParameter("@Id", id)) > 0;
        }
    }
}
