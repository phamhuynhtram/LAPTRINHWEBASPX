using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Data
{
    public class BannerDAL
    {
        // lấy danh sách banner đang hoạt động
        public List<Banner> GetActiveBanners()
        {
            var list = new List<Banner>();
            string sql = "SELECT * FROM Banner WHERE TrangThai = 1 ORDER BY ThuTu ASC";
            DataTable dt = DatabaseHelper.ExecuteQuery(sql);
            foreach (DataRow r in dt.Rows)
            {
                list.Add(new Banner
                {
                    MaBanner = Convert.ToInt32(r["MaBanner"]),
                    TieuDe = r["TieuDe"].ToString(),
                    PhuDe = r["PhuDe"] != DBNull.Value ? r["PhuDe"].ToString() : "",
                    HinhAnh = r["HinhAnh"].ToString(),
                    LienKet = r["LienKet"] != DBNull.Value ? r["LienKet"].ToString() : "/Flowers.aspx",
                    ThuTu = Convert.ToInt32(r["ThuTu"]),
                    TrangThai = Convert.ToBoolean(r["TrangThai"])
                });
            }
            return list;
        }
    }
}
