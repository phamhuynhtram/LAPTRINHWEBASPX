using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Data
{
    public class MaGiamGiaDAL
    {
        // kiểm tra và áp dụng mã giảm giá
        public Tuple<bool, decimal, string, int?> CheckAndApply(string code, decimal tongTienHang)
        {
            using (var conn = DatabaseHelper.GetConnection())
            using (var cmd = new SqlCommand("sp_KiemTraVaApDungMaGiamGia", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Code", code.Trim().ToUpper());
                cmd.Parameters.AddWithValue("@TongTienHang", tongTienHang);

                var pVal = new SqlParameter("@HopLe", SqlDbType.Bit) { Direction = ParameterDirection.Output };
                var pDiscount = new SqlParameter("@SoTienGiam", SqlDbType.Decimal) { Direction = ParameterDirection.Output, Precision = 18, Scale = 0 };
                var pMsg = new SqlParameter("@ThongBao", SqlDbType.NVarChar, 255) { Direction = ParameterDirection.Output };

                cmd.Parameters.Add(pVal);
                cmd.Parameters.Add(pDiscount);
                cmd.Parameters.Add(pMsg);

                cmd.ExecuteNonQuery();

                bool valid = Convert.ToBoolean(pVal.Value);
                decimal discount = Convert.ToDecimal(pDiscount.Value);
                string message = pMsg.Value.ToString();

                int? voucherId = null;
                if (valid)
                {
                    string sqlId = "SELECT MaGiamGia FROM MaGiamGia WHERE Code = @Code";
                    object idObj = DatabaseHelper.ExecuteScalar(sqlId, new SqlParameter("@Code", code.Trim().ToUpper()));
                    if (idObj != null) voucherId = Convert.ToInt32(idObj);
                }

                return new Tuple<bool, decimal, string, int?>(valid, discount, message, voucherId);
            }
        }

        // lấy danh sách mã giảm giá
        public List<MaGiamGia> GetAll()
        {
            var list = new List<MaGiamGia>();
            string sql = "SELECT * FROM MaGiamGia ORDER BY NgayKetThuc DESC";
            DataTable dt = DatabaseHelper.ExecuteQuery(sql);
            foreach (DataRow r in dt.Rows)
            {
                list.Add(MapRow(r));
            }
            return list;
        }

        // lấy mã giảm giá theo mã
        public MaGiamGia GetById(int id)
        {
            string sql = "SELECT * FROM MaGiamGia WHERE MaGiamGia = @Id";
            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@Id", id));
            if (dt.Rows.Count > 0)
            {
                return MapRow(dt.Rows[0]);
            }
            return null;
        }

        // thêm mã giảm giá mới
        public void Insert(MaGiamGia m)
        {
            string sql = @"INSERT INTO MaGiamGia (Code, MoTa, PhanTramGiam, SoTienGiamToiDa, DonHangToiThieu, SoLuong, DaDung, NgayBatDau, NgayKetThuc, TrangThai)
                           VALUES (@Code, @MoTa, @PhanTramGiam, @SoTienGiamToiDa, @DonHangToiThieu, @SoLuong, 0, @NgayBatDau, @NgayKetThuc, @TrangThai)";
            DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Code", m.Code.Trim().ToUpper()),
                new SqlParameter("@MoTa", m.MoTa ?? ""),
                new SqlParameter("@PhanTramGiam", m.PhanTramGiam),
                new SqlParameter("@SoTienGiamToiDa", m.SoTienGiamToiDa),
                new SqlParameter("@DonHangToiThieu", m.DonHangToiThieu),
                new SqlParameter("@SoLuong", m.SoLuong),
                new SqlParameter("@NgayBatDau", m.NgayBatDau),
                new SqlParameter("@NgayKetThuc", m.NgayKetThuc),
                new SqlParameter("@TrangThai", m.TrangThai)
            );
        }

        // cập nhật mã giảm giá
        public void Update(MaGiamGia m)
        {
            string sql = @"UPDATE MaGiamGia 
                           SET Code = @Code, MoTa = @MoTa, PhanTramGiam = @PhanTramGiam, SoTienGiamToiDa = @SoTienGiamToiDa, 
                               DonHangToiThieu = @DonHangToiThieu, SoLuong = @SoLuong, NgayBatDau = @NgayBatDau, 
                               NgayKetThuc = @NgayKetThuc, TrangThai = @TrangThai
                           WHERE MaGiamGia = @Id";
            DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Id", m.MaGiamGiaId),
                new SqlParameter("@Code", m.Code.Trim().ToUpper()),
                new SqlParameter("@MoTa", m.MoTa ?? ""),
                new SqlParameter("@PhanTramGiam", m.PhanTramGiam),
                new SqlParameter("@SoTienGiamToiDa", m.SoTienGiamToiDa),
                new SqlParameter("@DonHangToiThieu", m.DonHangToiThieu),
                new SqlParameter("@SoLuong", m.SoLuong),
                new SqlParameter("@NgayBatDau", m.NgayBatDau),
                new SqlParameter("@NgayKetThuc", m.NgayKetThuc),
                new SqlParameter("@TrangThai", m.TrangThai)
            );
        }

        // xóa mã giảm giá
        public void Delete(int id)
        {
            string sql = "DELETE FROM MaGiamGia WHERE MaGiamGia = @Id";
            DatabaseHelper.ExecuteNonQuery(sql, new SqlParameter("@Id", id));
        }

        private MaGiamGia MapRow(DataRow r)
        {
            return new MaGiamGia
            {
                MaGiamGiaId = Convert.ToInt32(r["MaGiamGia"]),
                Code = r["Code"].ToString(),
                MoTa = r["MoTa"] == DBNull.Value ? "" : r["MoTa"].ToString(),
                PhanTramGiam = Convert.ToInt32(r["PhanTramGiam"]),
                SoTienGiamToiDa = Convert.ToDecimal(r["SoTienGiamToiDa"]),
                DonHangToiThieu = Convert.ToDecimal(r["DonHangToiThieu"]),
                SoLuong = Convert.ToInt32(r["SoLuong"]),
                DaDung = Convert.ToInt32(r["DaDung"]),
                NgayBatDau = Convert.ToDateTime(r["NgayBatDau"]),
                NgayKetThuc = Convert.ToDateTime(r["NgayKetThuc"]),
                TrangThai = Convert.ToBoolean(r["TrangThai"])
            };
        }
    }
}