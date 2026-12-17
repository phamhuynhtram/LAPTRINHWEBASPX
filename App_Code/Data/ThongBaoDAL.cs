using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;

namespace HuynhTramFlowers.Data
{
    public class ThongBaoItem
    {
        public int MaThongBao { get; set; }
        public int? MaDonHang { get; set; }
        public string TieuDe { get; set; }
        public string NoiDung { get; set; }
        public bool DaDoc { get; set; }
        public string ThoiGian { get; set; }
    }

    public class ThongBaoDAL
    {
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings[ConfigurationManager.ConnectionStrings.Count - 1].ConnectionString;
        }

        // lấy danh sách thông báo theo người dùng
        public List<ThongBaoItem> GetByUser(int maNguoiDung, out int unreadCount)
        {
            var list = new List<ThongBaoItem>();
            unreadCount = 0;

            using (var conn = new SqlConnection(GetConnectionString()))
            {
                conn.Open();
                string sql = @"
                    SELECT TOP 20 MaThongBao, MaDonHang, TieuDe, NoiDung, DaDoc, NgayTao
                    FROM ThongBao
                    WHERE MaNguoiDung = @uid
                    ORDER BY NgayTao DESC, MaThongBao DESC";

                using (var cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@uid", maNguoiDung);
                    using (var rd = cmd.ExecuteReader())
                    {
                        while (rd.Read())
                        {
                            bool daDoc = Convert.ToBoolean(rd["DaDoc"]);
                            if (!daDoc) unreadCount++;

                            list.Add(new ThongBaoItem
                            {
                                MaThongBao = Convert.ToInt32(rd["MaThongBao"]),
                                MaDonHang = rd["MaDonHang"] == DBNull.Value ? (int?)null : Convert.ToInt32(rd["MaDonHang"]),
                                TieuDe = rd["TieuDe"].ToString(),
                                NoiDung = rd["NoiDung"].ToString(),
                                DaDoc = daDoc,
                                ThoiGian = Convert.ToDateTime(rd["NgayTao"]).AddHours(7).ToString("dd/MM/yyyy HH:mm")
                            });
                        }
                    }
                }
            }
            return list;
        }

        // đánh dấu thông báo đã đọc
        public void MarkAsRead(int maNguoiDung, int maThongBao)
        {
            using (var conn = new SqlConnection(GetConnectionString()))
            {
                conn.Open();
                string sql = "UPDATE ThongBao SET DaDoc = 1 WHERE MaThongBao = @id AND MaNguoiDung = @uid";
                using (var cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@id", maThongBao);
                    cmd.Parameters.AddWithValue("@uid", maNguoiDung);
                    cmd.ExecuteNonQuery();
                }
            }
        }

        // đánh dấu tất cả thông báo đã đọc
        public void MarkAllAsRead(int maNguoiDung)
        {
            using (var conn = new SqlConnection(GetConnectionString()))
            {
                conn.Open();
                string sql = "UPDATE ThongBao SET DaDoc = 1 WHERE MaNguoiDung = @uid AND DaDoc = 0";
                using (var cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@uid", maNguoiDung);
                    cmd.ExecuteNonQuery();
                }
            }
        }

        // xóa tất cả thông báo của người dùng
        public void ClearAll(int maNguoiDung)
        {
            using (var conn = new SqlConnection(GetConnectionString()))
            {
                conn.Open();
                string sql = "DELETE FROM ThongBao WHERE MaNguoiDung = @uid";
                using (var cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@uid", maNguoiDung);
                    cmd.ExecuteNonQuery();
                }
            }
        }

        // thêm thông báo trạng thái đơn hàng
        public void ThemThongBaoDonHang(int maNguoiDung, int maDonHang, string trangThai, string maDonHangCode = null, string lyDoHuy = null)
        {
            string displayCode = !string.IsNullOrWhiteSpace(maDonHangCode) ? maDonHangCode.Trim() : "#" + maDonHang;
            string tieuDe;
            string noiDung;

            switch (trangThai)
            {
                case "DatHangThanhCong":
                case "CHO_XAC_NHAN":
                    tieuDe = "Đặt hoa thành công";
                    noiDung = string.Format("Đơn hàng {0} của bạn đã được tiếp nhận. Nghệ nhân HAUTE sẽ sớm chuẩn bị bó hoa tươi nhất!", displayCode);
                    break;
                case "DANG_CAM_HOA":
                case "Đang cắm hoa":
                    tieuDe = "Nghệ nhân đang cắm hoa";
                    noiDung = string.Format("Đơn hàng {0} đã được xác nhận và đang được các nghệ nhân tỉ mỉ thiết kế, gói ghém.", displayCode);
                    break;
                case "DANG_GIAO":
                case "Đang giao hàng":
                    tieuDe = "Hoa đang trên đường giao";
                    noiDung = string.Format("Shipper đã nhận đơn hàng {0} và đang giao hoa tươi đến tay người nhận.", displayCode);
                    break;
                case "HOAN_TAT":
                case "Đã hoàn tất":
                    tieuDe = "Giao hoa hoàn tất";
                    noiDung = string.Format("Đơn hàng {0} đã được giao thành công. Cảm ơn bạn đã tin chọn HAUTE Flowers!", displayCode);
                    break;
                case "DA_HUY":
                case "Đã hủy":
                    tieuDe = "Đơn hàng đã hủy";
                    if (!string.IsNullOrWhiteSpace(lyDoHuy))
                    {
                        noiDung = string.Format("Đơn hàng {0} đã bị hủy bởi cửa hàng. Lý do: {1}.", displayCode, lyDoHuy.Trim());
                    }
                    else
                    {
                        noiDung = string.Format("Đơn hàng {0} đã được hủy. Liên hệ hotline nếu bạn cần hỗ trợ thêm nhé.", displayCode);
                    }
                    break;
                default:
                    tieuDe = "Cập nhật đơn hàng " + displayCode;
                    noiDung = string.Format("Trạng thái đơn hàng {0} của bạn vừa chuyển sang: {1}.", displayCode, trangThai);
                    break;
            }

            using (var conn = new SqlConnection(GetConnectionString()))
            {
                conn.Open();
                string sql = "INSERT INTO ThongBao (MaNguoiDung, MaDonHang, TieuDe, NoiDung, DaDoc, NgayTao) VALUES (@uid, @oid, @td, @nd, 0, GETDATE())";
                using (var cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@uid", maNguoiDung);
                    cmd.Parameters.AddWithValue("@oid", maDonHang);
                    cmd.Parameters.AddWithValue("@td", tieuDe);
                    cmd.Parameters.AddWithValue("@nd", noiDung);
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}