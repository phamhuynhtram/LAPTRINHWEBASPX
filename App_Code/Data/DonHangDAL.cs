using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Data
{
    public class DonHangDAL
    {
        // tạo đơn hàng mới và tích điểm
        public int CreateOrder(DonHang o, List<ChiTietDonHang> items)
        {
            using (var conn = DatabaseHelper.GetConnection())
            using (var trans = conn.BeginTransaction())
            {
                try
                {
                    string orderCode = "HT-" + DateTime.UtcNow.AddHours(7).ToString("yyyyMMdd") + "-" + new Random().Next(1000, 9999).ToString();
                    string sqlOrder = @"
                        INSERT INTO DonHang (
                            MaDonHangCode, MaNguoiDung, MaGiamGia, HoTenNguoiNhan, SoDienThoaiNguoiNhan,
                            DiaChiGiaoHang, NgayGiaoHang, GioGiaoHang, LoiNhanThiep, PhuongThucThanhToan,
                            TrangThaiThanhToan, PhiGiaoHang, TongTienHang, SoTienGiam, TongThanhToan,
                            TrangThaiDonHang, GhiChu, NgayTao
                        ) VALUES (
                            @Code, @UserId, @VoucherId, @Name, @Phone,
                            @Address, @DeliverDate, @DeliverTime, @Note, @PaymentMethod,
                            @PaymentStatus, @ShipFee, @SubTotal, @Discount, @Total,
                            N'CHO_XAC_NHAN', @Remark, DATEADD(HOUR, 7, GETUTCDATE())
                        );
                        SELECT SCOPE_IDENTITY();";

                    var cmdOrder = new SqlCommand(sqlOrder, conn, trans);
                    cmdOrder.Parameters.AddWithValue("@Code", orderCode);
                    cmdOrder.Parameters.AddWithValue("@UserId", o.MaNguoiDung);
                    cmdOrder.Parameters.AddWithValue("@VoucherId", (object)o.MaGiamGia ?? DBNull.Value);
                    cmdOrder.Parameters.AddWithValue("@Name", o.HoTenNguoiNhan);
                    cmdOrder.Parameters.AddWithValue("@Phone", o.SoDienThoaiNguoiNhan);
                    cmdOrder.Parameters.AddWithValue("@Address", o.DiaChiGiaoHang);
                    cmdOrder.Parameters.AddWithValue("@DeliverDate", o.NgayGiaoHang);
                    cmdOrder.Parameters.AddWithValue("@DeliverTime", o.GioGiaoHang);
                    cmdOrder.Parameters.AddWithValue("@Note", (object)o.LoiNhanThiep ?? DBNull.Value);
                    cmdOrder.Parameters.AddWithValue("@PaymentMethod", o.PhuongThucThanhToan);
                    cmdOrder.Parameters.AddWithValue("@PaymentStatus", o.TrangThaiThanhToan);
                    cmdOrder.Parameters.AddWithValue("@ShipFee", o.PhiGiaoHang);
                    cmdOrder.Parameters.AddWithValue("@SubTotal", o.TongTienHang);
                    cmdOrder.Parameters.AddWithValue("@Discount", o.SoTienGiam);
                    cmdOrder.Parameters.AddWithValue("@Total", o.TongThanhToan);
                    cmdOrder.Parameters.AddWithValue("@Remark", (object)o.GhiChu ?? DBNull.Value);

                    int orderId = Convert.ToInt32(cmdOrder.ExecuteScalar());

                    foreach (var item in items)
                    {
                        string sqlItem = @"
                            INSERT INTO ChiTietDonHang (MaDonHang, MaBoHoa, TenBoHoa, DonGia, SoLuong, ThanhTien, LoiNhanThiep)
                            VALUES (@OrderId, @BoHoaId, @TenBoHoa, @DonGia, @SoLuong, @ThanhTien, @LoiNhan);
                            UPDATE BoHoa SET SoLuotBan = SoLuotBan + @SoLuong WHERE MaBoHoa = @BoHoaId;";

                        var cmdItem = new SqlCommand(sqlItem, conn, trans);
                        cmdItem.Parameters.AddWithValue("@OrderId", orderId);
                        cmdItem.Parameters.AddWithValue("@BoHoaId", item.MaBoHoa);
                        cmdItem.Parameters.AddWithValue("@TenBoHoa", item.TenBoHoa);
                        cmdItem.Parameters.AddWithValue("@DonGia", item.DonGia);
                        cmdItem.Parameters.AddWithValue("@SoLuong", item.SoLuong);
                        cmdItem.Parameters.AddWithValue("@ThanhTien", item.ThanhTien);
                        cmdItem.Parameters.AddWithValue("@LoiNhan", (object)item.LoiNhanThiep ?? DBNull.Value);
                        cmdItem.ExecuteNonQuery();
                    }

                    if (o.MaGiamGia.HasValue)
                    {
                        var cmdVoucher = new SqlCommand("UPDATE MaGiamGia SET DaDung = DaDung + 1 WHERE MaGiamGia = @VoucherId", conn, trans);
                        cmdVoucher.Parameters.AddWithValue("@VoucherId", o.MaGiamGia.Value);
                        cmdVoucher.ExecuteNonQuery();
                    }

                    var cmdSpend = new SqlCommand(@"
                        SELECT ISNULL(SUM(TongThanhToan), 0)
                        FROM DonHang
                        WHERE MaNguoiDung = @UserId
                          AND MaDonHang <> @OrderId
                          AND TrangThaiDonHang <> N'DA_HUY'", conn, trans);
                    cmdSpend.Parameters.AddWithValue("@UserId", o.MaNguoiDung);
                    cmdSpend.Parameters.AddWithValue("@OrderId", orderId);
                    decimal totalSpend = Convert.ToDecimal(cmdSpend.ExecuteScalar());

                    decimal rate = 0.01m;
                    if (totalSpend > 8000000m)
                        rate = 0.08m;
                    else if (totalSpend >= 3000000m)
                        rate = 0.05m;
                    else if (totalSpend >= 1000000m)
                        rate = 0.03m;

                    decimal rewardValue = o.TongThanhToan * rate;
                    int points = (int)Math.Floor(rewardValue / 1000m);
                    if (points > 0)
                    {
                        var cmdPoints = new SqlCommand("UPDATE NguoiDung SET DiemTichLuy = DiemTichLuy + @Points WHERE MaNguoiDung = @UserId", conn, trans);
                        cmdPoints.Parameters.AddWithValue("@Points", points);
                        cmdPoints.Parameters.AddWithValue("@UserId", o.MaNguoiDung);
                        cmdPoints.ExecuteNonQuery();
                    }

                    trans.Commit();
                    o.MaDonHang = orderId;
                    o.MaDonHangCode = orderCode;
                    return orderId;
                }
                catch
                {
                    trans.Rollback();
                    throw;
                }
            }
        }

        // tính tổng chi tiêu của người dùng
        public decimal GetTotalSpendByUserId(int userId)
        {
            string sql = @"
                SELECT ISNULL(SUM(TongThanhToan), 0)
                FROM DonHang
                WHERE MaNguoiDung = @UserId
                  AND TrangThaiDonHang <> N'DA_HUY'";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@UserId", userId));
            if (dt.Rows.Count == 0) return 0;
            return Convert.ToDecimal(dt.Rows[0][0]);
        }

        // lấy điểm tích lũy của người dùng
        public int GetUserPoints(int userId)
        {
            string sql = "SELECT ISNULL(DiemTichLuy, 0) FROM NguoiDung WHERE MaNguoiDung = @UserId";
            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@UserId", userId));
            if (dt.Rows.Count == 0) return 0;
            return Convert.ToInt32(dt.Rows[0][0]);
        }

        // lấy chi tiết đơn hàng theo mã
        public DonHang GetById(int id)
        {
            string sql = @"
                SELECT dh.*, nd.HoTen AS TenNguoiDat, mg.Code AS CodeGiamGia
                FROM DonHang dh
                INNER JOIN NguoiDung nd ON dh.MaNguoiDung = nd.MaNguoiDung
                LEFT JOIN MaGiamGia mg ON dh.MaGiamGia = mg.MaGiamGia
                WHERE dh.MaDonHang = @Id";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@Id", id));
            if (dt.Rows.Count == 0) return null;

            var order = MapRowToOrder(dt.Rows[0]);
            order.ChiTiet = GetItemsByOrderId(id);
            return order;
        }

        // lấy chi tiết đơn hàng theo mã code
        public DonHang GetByCode(string code)
        {
            string sql = @"
                SELECT dh.*, nd.HoTen AS TenNguoiDat, mg.Code AS CodeGiamGia
                FROM DonHang dh
                INNER JOIN NguoiDung nd ON dh.MaNguoiDung = nd.MaNguoiDung
                LEFT JOIN MaGiamGia mg ON dh.MaGiamGia = mg.MaGiamGia
                WHERE dh.MaDonHangCode = @Code";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@Code", code.Trim()));
            if (dt.Rows.Count == 0) return null;

            var order = MapRowToOrder(dt.Rows[0]);
            order.ChiTiet = GetItemsByOrderId(order.MaDonHang);
            return order;
        }

        // lấy danh sách đơn hàng theo người dùng
        public List<DonHang> GetByUserId(int userId)
        {
            var list = new List<DonHang>();
            string sql = @"
                SELECT dh.*, nd.HoTen AS TenNguoiDat, mg.Code AS CodeGiamGia
                FROM DonHang dh
                INNER JOIN NguoiDung nd ON dh.MaNguoiDung = nd.MaNguoiDung
                LEFT JOIN MaGiamGia mg ON dh.MaGiamGia = mg.MaGiamGia
                WHERE dh.MaNguoiDung = @UserId
                ORDER BY dh.NgayTao DESC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@UserId", userId));
            foreach (DataRow r in dt.Rows)
            {
                var o = MapRowToOrder(r);
                o.ChiTiet = GetItemsByOrderId(o.MaDonHang);
                list.Add(o);
            }
            return list;
        }

        // lấy danh sách đơn hàng
        public List<DonHang> GetAll(string statusFilter = null)
        {
            var list = new List<DonHang>();
            string sql = @"
                SELECT dh.*, nd.HoTen AS TenNguoiDat, mg.Code AS CodeGiamGia
                FROM DonHang dh
                INNER JOIN NguoiDung nd ON dh.MaNguoiDung = nd.MaNguoiDung
                LEFT JOIN MaGiamGia mg ON dh.MaGiamGia = mg.MaGiamGia";

            var cmdParams = new List<SqlParameter>();
            if (!string.IsNullOrEmpty(statusFilter) && statusFilter != "ALL")
            {
                sql += " WHERE dh.TrangThaiDonHang = @Status";
                cmdParams.Add(new SqlParameter("@Status", statusFilter));
            }
            sql += " ORDER BY dh.NgayTao DESC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, cmdParams.ToArray());
            foreach (DataRow r in dt.Rows)
            {
                list.Add(MapRowToOrder(r));
            }
            return list;
        }

        private void EnsureCancelReasonColumn(SqlConnection conn)
        {
            using (var cmdCol = new SqlCommand("IF COL_LENGTH('DonHang', 'LyDoHuy') IS NULL ALTER TABLE DonHang ADD LyDoHuy NVARCHAR(500) NULL", conn))
            {
                cmdCol.ExecuteNonQuery();
            }
        }

        // cập nhật trạng thái đơn hàng
        public bool UpdateStatus(int orderId, string newStatus, string paymentStatus = null, string cancelReason = null)
        {
            using (var conn = DatabaseHelper.GetConnection())
            {
                if (!string.IsNullOrWhiteSpace(cancelReason))
                {
                    EnsureCancelReasonColumn(conn);
                }

                using (var trans = conn.BeginTransaction())
                {
                    try
                    {
                        var cmdOld = new SqlCommand("SELECT TrangThaiDonHang FROM DonHang WITH (UPDLOCK, ROWLOCK) WHERE MaDonHang = @Id", conn, trans);
                        cmdOld.Parameters.AddWithValue("@Id", orderId);
                        object oldObj = cmdOld.ExecuteScalar();
                        if (oldObj == null || oldObj == DBNull.Value)
                        {
                            trans.Rollback();
                            return false;
                        }

                        string oldStatus = oldObj.ToString().Trim();

                        string sql = "UPDATE DonHang SET TrangThaiDonHang = @Status";
                        var cmdUpdate = new SqlCommand();
                        cmdUpdate.Connection = conn;
                        cmdUpdate.Transaction = trans;
                        cmdUpdate.Parameters.AddWithValue("@Status", newStatus);
                        cmdUpdate.Parameters.AddWithValue("@Id", orderId);

                        if (!string.IsNullOrEmpty(paymentStatus))
                        {
                            sql += ", TrangThaiThanhToan = @PaymentStatus";
                            cmdUpdate.Parameters.AddWithValue("@PaymentStatus", paymentStatus);
                        }

                        bool wasCancelled = IsCancelledStatus(oldStatus);
                        bool isNowCancelled = IsCancelledStatus(newStatus);

                        if (isNowCancelled && !string.IsNullOrWhiteSpace(cancelReason))
                        {
                            sql += ", LyDoHuy = @CancelReason";
                            cmdUpdate.Parameters.AddWithValue("@CancelReason", cancelReason.Trim());
                        }

                        sql += " WHERE MaDonHang = @Id";
                        cmdUpdate.CommandText = sql;

                        int rows = cmdUpdate.ExecuteNonQuery();
                        if (rows <= 0)
                        {
                            trans.Rollback();
                            return false;
                        }

                        if (!wasCancelled && isNowCancelled)
                        {
                            string sqlRestore = @"
                            UPDATE b
                            SET b.SoLuotBan = CASE WHEN ISNULL(b.SoLuotBan, 0) >= ct.TongSoLuong THEN ISNULL(b.SoLuotBan, 0) - ct.TongSoLuong ELSE 0 END
                            FROM BoHoa b
                            INNER JOIN (
                                SELECT MaBoHoa, SUM(SoLuong) AS TongSoLuong
                                FROM ChiTietDonHang
                                WHERE MaDonHang = @Id
                                GROUP BY MaBoHoa
                            ) ct ON b.MaBoHoa = ct.MaBoHoa";

                            var cmdRestore = new SqlCommand(sqlRestore, conn, trans);
                            cmdRestore.Parameters.AddWithValue("@Id", orderId);
                            cmdRestore.ExecuteNonQuery();
                        }
                        else if (wasCancelled && !isNowCancelled)
                        {
                            string sqlReAdd = @"
                            UPDATE b
                            SET b.SoLuotBan = ISNULL(b.SoLuotBan, 0) + ct.TongSoLuong
                            FROM BoHoa b
                            INNER JOIN (
                                SELECT MaBoHoa, SUM(SoLuong) AS TongSoLuong
                                FROM ChiTietDonHang
                                WHERE MaDonHang = @Id
                                GROUP BY MaBoHoa
                            ) ct ON b.MaBoHoa = ct.MaBoHoa";

                            var cmdReAdd = new SqlCommand(sqlReAdd, conn, trans);
                            cmdReAdd.Parameters.AddWithValue("@Id", orderId);
                            cmdReAdd.ExecuteNonQuery();
                        }

                        trans.Commit();
                        return true;
                    }
                    catch
                    {
                        trans.Rollback();
                        throw;
                    }
                }
            }
        }

        private bool IsCancelledStatus(string status)
        {
            if (string.IsNullOrWhiteSpace(status)) return false;
            string s = status.Trim();
            return string.Equals(s, "DA_HUY", StringComparison.OrdinalIgnoreCase)
                || string.Equals(s, "Đã hủy", StringComparison.OrdinalIgnoreCase)
                || string.Equals(s, "Cancelled", StringComparison.OrdinalIgnoreCase);
        }

        // lấy danh sách sản phẩm trong đơn hàng
        public List<ChiTietDonHang> GetItemsByOrderId(int orderId)
        {
            var list = new List<ChiTietDonHang>();
            string sql = @"
                SELECT ct.*, b.HinhAnhChinh 
                FROM ChiTietDonHang ct
                LEFT JOIN BoHoa b ON ct.MaBoHoa = b.MaBoHoa
                WHERE ct.MaDonHang = @OrderId";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@OrderId", orderId));
            foreach (DataRow r in dt.Rows)
            {
                list.Add(new ChiTietDonHang
                {
                    MaChiTiet = Convert.ToInt32(r["MaChiTiet"]),
                    MaDonHang = Convert.ToInt32(r["MaDonHang"]),
                    MaBoHoa = Convert.ToInt32(r["MaBoHoa"]),
                    TenBoHoa = r["TenBoHoa"].ToString(),
                    HinhAnh = r["HinhAnhChinh"] != DBNull.Value ? r["HinhAnhChinh"].ToString() : "/Content/images/rose.jpg",
                    DonGia = Convert.ToDecimal(r["DonGia"]),
                    SoLuong = Convert.ToInt32(r["SoLuong"]),
                    ThanhTien = Convert.ToDecimal(r["ThanhTien"]),
                    LoiNhanThiep = r["LoiNhanThiep"] != DBNull.Value ? r["LoiNhanThiep"].ToString() : ""
                });
            }
            return list;
        }

        // lấy số liệu thống kê tổng quan
        public DataTable GetDashboardStats()
        {
            string sql = @"
                SELECT 
                    (SELECT COUNT(*) FROM DonHang 
                     WHERE TrangThaiDonHang IN (N'CHO_XAC_NHAN', N'DANG_CAM_HOA', N'Chờ xác nhận', N'Chờ xử lý', N'Đang cắm hoa', N'Pending')
                       AND TrangThaiDonHang NOT IN (N'DA_HUY', N'HOAN_TAT', N'DANG_GIAO', N'Đã hủy', N'Cancelled', N'Hoàn tất', N'Đã giao', N'Đang giao hoa')) AS DonChoXacNhan,
                    (SELECT COUNT(*) FROM NguoiDung nd INNER JOIN VaiTro vt ON nd.MaVaiTro = vt.MaVaiTro WHERE vt.TenVaiTro = N'KhachHang') AS TongKhachHang,
                    (SELECT ISNULL(SUM(TongThanhToan), 0) FROM DonHang WHERE TrangThaiDonHang = N'HOAN_TAT') AS TongDoanhThuToanShop";
            return DatabaseHelper.ExecuteQuery(sql);
        }

        // lấy doanh thu bảy ngày gần nhất
        public DataTable GetRevenue7Days()
        {
            string sql = @"
        SELECT 
            CAST(NgayTao AS DATE) AS Ngay,
            SUM(CASE WHEN TrangThaiDonHang = N'HOAN_TAT' THEN TongThanhToan ELSE 0 END) AS DoanhThu
        FROM DonHang
        WHERE CAST(NgayTao AS DATE) >= DATEADD(DAY, -6, CAST(DATEADD(HOUR, 7, GETUTCDATE()) AS DATE))
        GROUP BY CAST(NgayTao AS DATE)
        ORDER BY Ngay ASC";
            return DatabaseHelper.ExecuteQuery(sql);
        }

        private DonHang MapRowToOrder(DataRow r)
        {
            return new DonHang
            {
                MaDonHang = Convert.ToInt32(r["MaDonHang"]),
                MaDonHangCode = r["MaDonHangCode"].ToString(),
                MaNguoiDung = Convert.ToInt32(r["MaNguoiDung"]),
                TenNguoiDat = r.Table.Columns.Contains("TenNguoiDat") ? r["TenNguoiDat"].ToString() : "",
                MaGiamGia = r["MaGiamGia"] != DBNull.Value ? (int?)Convert.ToInt32(r["MaGiamGia"]) : null,
                CodeGiamGia = r.Table.Columns.Contains("CodeGiamGia") && r["CodeGiamGia"] != DBNull.Value ? r["CodeGiamGia"].ToString() : "",
                HoTenNguoiNhan = r["HoTenNguoiNhan"].ToString(),
                SoDienThoaiNguoiNhan = r["SoDienThoaiNguoiNhan"].ToString(),
                DiaChiGiaoHang = r["DiaChiGiaoHang"].ToString(),
                NgayGiaoHang = Convert.ToDateTime(r["NgayGiaoHang"]),
                GioGiaoHang = r["GioGiaoHang"].ToString(),
                LoiNhanThiep = r["LoiNhanThiep"] != DBNull.Value ? r["LoiNhanThiep"].ToString() : "",
                PhuongThucThanhToan = r["PhuongThucThanhToan"].ToString(),
                TrangThaiThanhToan = r["TrangThaiThanhToan"].ToString(),
                PhiGiaoHang = Convert.ToDecimal(r["PhiGiaoHang"]),
                TongTienHang = Convert.ToDecimal(r["TongTienHang"]),
                SoTienGiam = Convert.ToDecimal(r["SoTienGiam"]),
                TongThanhToan = Convert.ToDecimal(r["TongThanhToan"]),
                TrangThaiDonHang = r["TrangThaiDonHang"].ToString(),
                GhiChu = r["GhiChu"] != DBNull.Value ? r["GhiChu"].ToString() : "",
                LyDoHuy = r.Table.Columns.Contains("LyDoHuy") && r["LyDoHuy"] != DBNull.Value ? r["LyDoHuy"].ToString() : "",
                NgayTao = Convert.ToDateTime(r["NgayTao"])
            };
        }
    }
}