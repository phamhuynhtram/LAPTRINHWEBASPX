using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Data
{
    public class GioHangDAL
    {
        public const int MaxQuantityPerItem = 10;

        // lấy hoặc tạo mã giỏ hàng
        public int GetOrCreateGioHangId(int maNguoiDung)
        {
            string sqlFind = "SELECT TOP 1 MaGioHang FROM GioHang WHERE MaNguoiDung = @MaNguoiDung";
            DataTable dt = DatabaseHelper.ExecuteQuery(sqlFind, new SqlParameter[]
            {
                new SqlParameter("@MaNguoiDung", maNguoiDung)
            });

            if (dt.Rows.Count > 0)
            {
                return Convert.ToInt32(dt.Rows[0]["MaGioHang"]);
            }

            string sqlInsert = @"
                INSERT INTO GioHang (MaNguoiDung, NgayTao, NgayCapNhat)
                OUTPUT INSERTED.MaGioHang
                VALUES (@MaNguoiDung, GETDATE(), GETDATE())";

            DataTable dtNew = DatabaseHelper.ExecuteQuery(sqlInsert, new SqlParameter[]
            {
                new SqlParameter("@MaNguoiDung", maNguoiDung)
            });

            return dtNew.Rows.Count > 0 ? Convert.ToInt32(dtNew.Rows[0][0]) : 0;
        }

        // lấy danh sách sản phẩm trong giỏ hàng
        public List<GioHangItem> GetCartByUserId(int maNguoiDung)
        {
            var list = new List<GioHangItem>();
            string sql = @"
                SELECT 
                    ct.MaBoHoa,
                    bh.TenBoHoa,
                    bh.HinhAnhChinh,
                    CASE WHEN bh.GiaKhuyenMai IS NOT NULL AND bh.GiaKhuyenMai > 0 AND bh.GiaKhuyenMai < bh.GiaGoc 
                         THEN bh.GiaKhuyenMai ELSE bh.GiaGoc END AS DonGia,
                    ct.SoLuong,
                    ct.LoiNhanThiep
                FROM GioHang gh
                INNER JOIN ChiTietGioHang ct ON gh.MaGioHang = ct.MaGioHang
                INNER JOIN BoHoa bh ON ct.MaBoHoa = bh.MaBoHoa
                WHERE gh.MaNguoiDung = @MaNguoiDung
                  AND ISNULL(bh.DaXoa, 0) = 0
                ORDER BY ct.NgayThem ASC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter[]
            {
                new SqlParameter("@MaNguoiDung", maNguoiDung)
            });

            foreach (DataRow r in dt.Rows)
            {
                int qty = Convert.ToInt32(r["SoLuong"]);
                if (qty < 1) qty = 1;
                if (qty > MaxQuantityPerItem) qty = MaxQuantityPerItem;

                list.Add(new GioHangItem
                {
                    MaBoHoa = Convert.ToInt32(r["MaBoHoa"]),
                    TenBoHoa = r["TenBoHoa"].ToString(),
                    HinhAnh = r["HinhAnhChinh"].ToString(),
                    DonGia = Convert.ToDecimal(r["DonGia"]),
                    SoLuong = qty,
                    LoiNhanThiep = r["LoiNhanThiep"] != DBNull.Value ? r["LoiNhanThiep"].ToString() : ""
                });
            }

            return list;
        }

        // thêm hoặc cập nhật sản phẩm trong giỏ
        public void AddOrUpdateItem(int maNguoiDung, int maBoHoa, int soLuongThem, string loiNhanThiep)
        {
            bool wasCapped;
            AddOrUpdateItem(maNguoiDung, maBoHoa, soLuongThem, loiNhanThiep, out wasCapped);
        }

        public void AddOrUpdateItem(int maNguoiDung, int maBoHoa, int soLuongThem, string loiNhanThiep, out bool wasCapped)
        {
            wasCapped = false;
            int maGioHang = GetOrCreateGioHangId(maNguoiDung);
            if (maGioHang <= 0) return;

            string sqlCheck = @"
                SELECT MaChiTiet, SoLuong, LoiNhanThiep 
                FROM ChiTietGioHang 
                WHERE MaGioHang = @MaGioHang AND MaBoHoa = @MaBoHoa";

            DataTable dt = DatabaseHelper.ExecuteQuery(sqlCheck, new SqlParameter[]
            {
                new SqlParameter("@MaGioHang", maGioHang),
                new SqlParameter("@MaBoHoa", maBoHoa)
            });

            if (dt.Rows.Count > 0)
            {
                int maChiTiet = Convert.ToInt32(dt.Rows[0]["MaChiTiet"]);
                int currentQty = Convert.ToInt32(dt.Rows[0]["SoLuong"]);
                string currentMsg = dt.Rows[0]["LoiNhanThiep"] != DBNull.Value ? dt.Rows[0]["LoiNhanThiep"].ToString() : "";

                int newQty = currentQty + soLuongThem;
                if (newQty > MaxQuantityPerItem)
                {
                    newQty = MaxQuantityPerItem;
                    wasCapped = true;
                }
                if (newQty < 1) newQty = 1;
                string newMsg = !string.IsNullOrWhiteSpace(loiNhanThiep) ? loiNhanThiep.Trim() : currentMsg;

                string sqlUpdate = @"
                    UPDATE ChiTietGioHang 
                    SET SoLuong = @SoLuong, LoiNhanThiep = @LoiNhanThiep
                    WHERE MaChiTiet = @MaChiTiet";

                DatabaseHelper.ExecuteNonQuery(sqlUpdate, new SqlParameter[]
                {
                    new SqlParameter("@SoLuong", newQty),
                    new SqlParameter("@LoiNhanThiep", (object)newMsg ?? DBNull.Value),
                    new SqlParameter("@MaChiTiet", maChiTiet)
                });
            }
            else
            {
                int insertQty = soLuongThem < 1 ? 1 : soLuongThem;
                if (insertQty > MaxQuantityPerItem)
                {
                    insertQty = MaxQuantityPerItem;
                    wasCapped = true;
                }
                string msg = !string.IsNullOrWhiteSpace(loiNhanThiep) ? loiNhanThiep.Trim() : null;

                string sqlInsert = @"
                    INSERT INTO ChiTietGioHang (MaGioHang, MaBoHoa, SoLuong, LoiNhanThiep, NgayThem)
                    VALUES (@MaGioHang, @MaBoHoa, @SoLuong, @LoiNhanThiep, GETDATE())";

                DatabaseHelper.ExecuteNonQuery(sqlInsert, new SqlParameter[]
                {
                    new SqlParameter("@MaGioHang", maGioHang),
                    new SqlParameter("@MaBoHoa", maBoHoa),
                    new SqlParameter("@SoLuong", insertQty),
                    new SqlParameter("@LoiNhanThiep", (object)msg ?? DBNull.Value)
                });
            }

            TouchGioHang(maGioHang);
        }

        // cập nhật số lượng sản phẩm trong giỏ
        public void SetItemQuantity(int maNguoiDung, int maBoHoa, int soLuongMoi)
        {
            int maGioHang = GetOrCreateGioHangId(maNguoiDung);
            if (maGioHang <= 0) return;

            if (soLuongMoi <= 0)
            {
                RemoveItem(maNguoiDung, maBoHoa);
                return;
            }

            if (soLuongMoi > MaxQuantityPerItem) soLuongMoi = MaxQuantityPerItem;

            string sql = @"
                UPDATE ChiTietGioHang 
                SET SoLuong = @SoLuong 
                WHERE MaGioHang = @MaGioHang AND MaBoHoa = @MaBoHoa";

            DatabaseHelper.ExecuteNonQuery(sql, new SqlParameter[]
            {
                new SqlParameter("@SoLuong", soLuongMoi),
                new SqlParameter("@MaGioHang", maGioHang),
                new SqlParameter("@MaBoHoa", maBoHoa)
            });

            TouchGioHang(maGioHang);
        }

        // xóa sản phẩm khỏi giỏ hàng
        public void RemoveItem(int maNguoiDung, int maBoHoa)
        {
            string sql = @"
                DELETE ct
                FROM ChiTietGioHang ct
                INNER JOIN GioHang gh ON ct.MaGioHang = gh.MaGioHang
                WHERE gh.MaNguoiDung = @MaNguoiDung AND ct.MaBoHoa = @MaBoHoa";

            DatabaseHelper.ExecuteNonQuery(sql, new SqlParameter[]
            {
                new SqlParameter("@MaNguoiDung", maNguoiDung),
                new SqlParameter("@MaBoHoa", maBoHoa)
            });
        }

        // xóa toàn bộ giỏ hàng
        public void ClearCart(int maNguoiDung)
        {
            string sql = @"
                DELETE ct
                FROM ChiTietGioHang ct
                INNER JOIN GioHang gh ON ct.MaGioHang = gh.MaGioHang
                WHERE gh.MaNguoiDung = @MaNguoiDung";

            DatabaseHelper.ExecuteNonQuery(sql, new SqlParameter[]
            {
                new SqlParameter("@MaNguoiDung", maNguoiDung)
            });
        }

        // đồng bộ giỏ hàng khi đăng nhập
        public List<GioHangItem> MergeAndSyncOnLogin(int maNguoiDung, List<GioHangItem> sessionCart)
        {
            if (sessionCart != null && sessionCart.Count > 0)
            {
                foreach (var item in sessionCart)
                {
                    AddOrUpdateItem(maNguoiDung, item.MaBoHoa, item.SoLuong, item.LoiNhanThiep);
                }
            }
            return GetCartByUserId(maNguoiDung);
        }

        // cập nhật thời gian giỏ hàng
        private void TouchGioHang(int maGioHang)
        {
            string sql = "UPDATE GioHang SET NgayCapNhat = GETDATE() WHERE MaGioHang = @MaGioHang";
            DatabaseHelper.ExecuteNonQuery(sql, new SqlParameter[]
            {
                new SqlParameter("@MaGioHang", maGioHang)
            });
        }
    }
}