using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Data
{
    public class TinNhanDAL
    {
        public string GetCustomerNameByPhone(string sdt)
        {
            string phone = (sdt ?? "").Trim();
            if (string.IsNullOrEmpty(phone)) return null;
            string sql = @"
                SELECT TOP 1 HoTenKhach FROM TinNhanHoTro
                WHERE SdtKhach = @Sdt AND HoTenKhach IS NOT NULL AND LTRIM(RTRIM(HoTenKhach)) <> ''
                ORDER BY NgayGui ASC, MaTinNhan ASC";
            object res = DatabaseHelper.ExecuteScalar(sql, new SqlParameter("@Sdt", phone));
            return res != null && res != DBNull.Value ? res.ToString().Trim() : null;
        }

        // gửi tin nhắn hỗ trợ
        public int SendMessage(TinNhan m)
        {
            string canonicalName = GetCustomerNameByPhone(m.SdtKhach);
            string finalName = !string.IsNullOrWhiteSpace(canonicalName) ? canonicalName : m.HoTenKhach;

            string sql = @"
                INSERT INTO TinNhanHoTro (MaNguoiDung, HoTenKhach, SdtKhach, NoiDung, NgayGui)
                VALUES (@UserId, @Name, @Phone, @Content, DATEADD(HOUR, 7, GETUTCDATE()));
                SELECT SCOPE_IDENTITY();";

            object newId = DatabaseHelper.ExecuteScalar(sql,
                new SqlParameter("@UserId", (object)m.MaNguoiDung ?? DBNull.Value),
                new SqlParameter("@Name", finalName),
                new SqlParameter("@Phone", m.SdtKhach),
                new SqlParameter("@Content", m.NoiDung)
            );
            return Convert.ToInt32(newId);
        }

        // lấy tất cả tin nhắn hỗ trợ
        public List<TinNhan> GetAll()
        {
            var list = new List<TinNhan>();
            string sql = @"
            SELECT * FROM TinNhanHoTro
            ORDER BY 
            CASE WHEN PhiaShopTraLoi IS NULL OR LTRIM(RTRIM(PhiaShopTraLoi)) = '' THEN 0 ELSE 1 END,
            NgayGui DESC,
            MaTinNhan DESC";
            DataTable dt = DatabaseHelper.ExecuteQuery(sql);
            foreach (DataRow r in dt.Rows)
            {
                list.Add(MapRow(r));
            }
            return list;
        }

        // lấy lịch sử tin nhắn của khách
        public List<TinNhan> GetMessagesForCustomer(string sdt, int? userId)
        {
            var list = new List<TinNhan>();
            string sql = @"
                SELECT * FROM TinNhanHoTro
                WHERE (@Sdt <> '' AND SdtKhach = @Sdt)
                   OR (@UserId IS NOT NULL AND MaNguoiDung = @UserId)
                ORDER BY NgayGui ASC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql,
                new SqlParameter("@Sdt", sdt ?? ""),
                new SqlParameter("@UserId", (object)userId ?? DBNull.Value)
            );

            foreach (DataRow r in dt.Rows)
            {
                list.Add(MapRow(r));
            }
            return list;
        }

        // lấy tin nhắn theo mã
        public TinNhan GetById(int id)
        {
            string sql = "SELECT * FROM TinNhanHoTro WHERE MaTinNhan = @Id";
            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@Id", id));
            if (dt.Rows.Count == 0) return null;
            return MapRow(dt.Rows[0]);
        }

        // trả lời tin nhắn khách hàng
        public bool Reply(int id, string reply)
        {
            string sql = "UPDATE TinNhanHoTro SET PhiaShopTraLoi = @Reply, DaXem = 1 WHERE MaTinNhan = @Id";
            return DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Reply", reply),
                new SqlParameter("@Id", id)) > 0;
        }

        // xóa tin nhắn hỗ trợ
        public bool Delete(int id)
        {
            string sql = "DELETE FROM TinNhanHoTro WHERE MaTinNhan = @Id";
            return DatabaseHelper.ExecuteNonQuery(sql, new SqlParameter("@Id", id)) > 0;
        }

        private TinNhan MapRow(DataRow r)
        {
            return new TinNhan
            {
                MaTinNhan = Convert.ToInt32(r["MaTinNhan"]),
                MaNguoiDung = r["MaNguoiDung"] != DBNull.Value ? (int?)Convert.ToInt32(r["MaNguoiDung"]) : null,
                HoTenKhach = r["HoTenKhach"].ToString(),
                SdtKhach = r["SdtKhach"].ToString(),
                NoiDung = r["NoiDung"].ToString(),
                PhiaShopTraLoi = r["PhiaShopTraLoi"] != DBNull.Value ? r["PhiaShopTraLoi"].ToString() : "",
                DaXem = Convert.ToBoolean(r["DaXem"]),
                NgayGui = Convert.ToDateTime(r["NgayGui"])
            };
        }
    }
}