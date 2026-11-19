using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Data
{
    public class MaGiamGiaDAL
    {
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

        public List<MaGiamGia> GetAll()
        {
            var list = new List<MaGiamGia>();
            string sql = "SELECT * FROM MaGiamGia ORDER BY NgayKetThuc DESC";
            DataTable dt = DatabaseHelper.ExecuteQuery(sql);
            foreach (DataRow r in dt.Rows)
            {
                list.Add(new MaGiamGia
                {
                    MaGiamGiaId = Convert.ToInt32(r["MaGiamGia"]),
                    Code = r["Code"].ToString(),
                    MoTa = r["MoTa"].ToString(),
                    PhanTramGiam = Convert.ToInt32(r["PhanTramGiam"]),
                    SoTienGiamToiDa = Convert.ToDecimal(r["SoTienGiamToiDa"]),
                    DonHangToiThieu = Convert.ToDecimal(r["DonHangToiThieu"]),
                    SoLuong = Convert.ToInt32(r["SoLuong"]),
                    DaDung = Convert.ToInt32(r["DaDung"]),
                    NgayBatDau = Convert.ToDateTime(r["NgayBatDau"]),
                    NgayKetThuc = Convert.ToDateTime(r["NgayKetThuc"]),
                    TrangThai = Convert.ToBoolean(r["TrangThai"])
                });
            }
            return list;
        }
    }
}
