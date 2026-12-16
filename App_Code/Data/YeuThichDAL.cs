using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;

namespace HuynhTramFlowers.Data
{
    public class YeuThichDAL
    {
        // lấy danh sách mã bó hoa yêu thích
        public List<int> GetBouquetIdsByUser(int maNguoiDung)
        {
            var list = new List<int>();
            string sql = @"
                SELECT yt.MaBoHoa
                FROM YeuThich yt
                INNER JOIN BoHoa b ON yt.MaBoHoa = b.MaBoHoa
                WHERE yt.MaNguoiDung = @MaNguoiDung AND b.DaXoa = 0";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@MaNguoiDung", maNguoiDung));
            foreach (DataRow r in dt.Rows)
            {
                list.Add(Convert.ToInt32(r["MaBoHoa"]));
            }
            return list;
        }

        // thêm hoặc bỏ yêu thích bó hoa
        public bool Toggle(int maNguoiDung, int maBoHoa, out bool isAdded)
        {
            string checkSql = "SELECT COUNT(1) FROM YeuThich WHERE MaNguoiDung = @MaNguoiDung AND MaBoHoa = @MaBoHoa";
            object countObj = DatabaseHelper.ExecuteScalar(checkSql,
                new SqlParameter("@MaNguoiDung", maNguoiDung),
                new SqlParameter("@MaBoHoa", maBoHoa));

            int count = countObj != null ? Convert.ToInt32(countObj) : 0;
            if (count > 0)
            {
                string delSql = "DELETE FROM YeuThich WHERE MaNguoiDung = @MaNguoiDung AND MaBoHoa = @MaBoHoa";
                DatabaseHelper.ExecuteNonQuery(delSql,
                    new SqlParameter("@MaNguoiDung", maNguoiDung),
                    new SqlParameter("@MaBoHoa", maBoHoa));
                isAdded = false;
                return true;
            }
            else
            {
                string insSql = "INSERT INTO YeuThich (MaNguoiDung, MaBoHoa) VALUES (@MaNguoiDung, @MaBoHoa)";
                DatabaseHelper.ExecuteNonQuery(insSql,
                    new SqlParameter("@MaNguoiDung", maNguoiDung),
                    new SqlParameter("@MaBoHoa", maBoHoa));
                isAdded = true;
                return true;
            }
        }

        // xóa bó hoa khỏi danh sách yêu thích
        public bool Remove(int maNguoiDung, int maBoHoa)
        {
            string sql = "DELETE FROM YeuThich WHERE MaNguoiDung = @MaNguoiDung AND MaBoHoa = @MaBoHoa";
            return DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@MaNguoiDung", maNguoiDung),
                new SqlParameter("@MaBoHoa", maBoHoa)) > 0;
        }
    }
}