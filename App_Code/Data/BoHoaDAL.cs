using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Data
{
    public class BoHoaDAL
    {
        // lấy và lọc danh sách bó hoa
        public List<BoHoa> GetAll(int? maDanhMuc = null, decimal? giaTu = null, decimal? giaDen = null, string keyword = null, string sortBy = null, int? maLoaiHoa = null)
        {
            var list = new List<BoHoa>();
            string sql = @"
                SELECT b.*, dm.TenDanhMuc 
                FROM BoHoa b
                INNER JOIN DanhMuc dm ON b.MaDanhMuc = dm.MaDanhMuc
                WHERE b.DaXoa = 0";

            var cmdParams = new List<SqlParameter>();

            if (maDanhMuc.HasValue && maDanhMuc.Value > 0)
            {
                sql += " AND b.MaDanhMuc = @MaDanhMuc";
                cmdParams.Add(new SqlParameter("@MaDanhMuc", maDanhMuc.Value));
            }

            if (maLoaiHoa.HasValue && maLoaiHoa.Value > 0)
            {
                sql += " AND EXISTS (SELECT 1 FROM BoHoa_LoaiHoa bhlh WHERE bhlh.MaBoHoa = b.MaBoHoa AND bhlh.MaLoaiHoa = @MaLoaiHoa)";
                cmdParams.Add(new SqlParameter("@MaLoaiHoa", maLoaiHoa.Value));
            }

            if (giaTu.HasValue)
            {
                sql += " AND ISNULL(b.GiaKhuyenMai, b.GiaGoc) >= @GiaTu";
                cmdParams.Add(new SqlParameter("@GiaTu", giaTu.Value));
            }

            if (giaDen.HasValue)
            {
                sql += " AND ISNULL(b.GiaKhuyenMai, b.GiaGoc) <= @GiaDen";
                cmdParams.Add(new SqlParameter("@GiaDen", giaDen.Value));
            }

            if (!string.IsNullOrWhiteSpace(keyword))
            {
                sql += @" AND (
                    b.TenBoHoa LIKE @Keyword 
                    OR b.MoTaNgan LIKE @Keyword 
                    OR b.YNghiaTongThe LIKE @Keyword
                    OR EXISTS (
                        SELECT 1 
                        FROM BoHoa_LoaiHoa bhlh
                        INNER JOIN LoaiHoa lh ON bhlh.MaLoaiHoa = lh.MaLoaiHoa
                        WHERE bhlh.MaBoHoa = b.MaBoHoa
                          AND (lh.TenLoaiHoa LIKE @Keyword OR lh.TenKhoaHoc LIKE @Keyword OR lh.YNghia LIKE @Keyword)
                    )
                )";
                cmdParams.Add(new SqlParameter("@Keyword", "%" + keyword.Trim() + "%"));
            }

            switch (sortBy)
            {
                case "gia_tang":
                    sql += " ORDER BY ISNULL(b.GiaKhuyenMai, b.GiaGoc) ASC";
                    break;
                case "gia_giam":
                    sql += " ORDER BY ISNULL(b.GiaKhuyenMai, b.GiaGoc) DESC";
                    break;
                case "ban_chay":
                    sql += " ORDER BY b.SoLuotBan DESC";
                    break;
                case "moi_nhat":
                default:
                    sql += " ORDER BY b.MaBoHoa DESC";
                    break;
            }

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, cmdParams.ToArray());
            foreach (DataRow r in dt.Rows)
            {
                list.Add(MapRowToBoHoa(r));
            }
            return list;
        }

        // lấy chi tiết bó hoa theo mã
        public BoHoa GetById(int id)
        {
            string sql = @"
                SELECT b.*, dm.TenDanhMuc 
                FROM BoHoa b
                INNER JOIN DanhMuc dm ON b.MaDanhMuc = dm.MaDanhMuc
                WHERE b.MaBoHoa = @Id AND b.DaXoa = 0";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@Id", id));
            if (dt.Rows.Count == 0) return null;

            var boHoa = MapRowToBoHoa(dt.Rows[0]);
            boHoa.DanhSachLoaiHoa = GetFlowersInBouquet(id);
            boHoa.DanhSachHinhAnh = GetImagesForBouquet(id);
            return boHoa;
        }

        // lấy chi tiết bó hoa theo slug
        public BoHoa GetBySlug(string slug)
        {
            string sql = @"
                SELECT b.*, dm.TenDanhMuc 
                FROM BoHoa b
                INNER JOIN DanhMuc dm ON b.MaDanhMuc = dm.MaDanhMuc
                WHERE b.Slug = @Slug AND b.DaXoa = 0";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@Slug", slug));
            if (dt.Rows.Count == 0) return null;

            var boHoa = MapRowToBoHoa(dt.Rows[0]);
            boHoa.DanhSachLoaiHoa = GetFlowersInBouquet(boHoa.MaBoHoa);
            boHoa.DanhSachHinhAnh = GetImagesForBouquet(boHoa.MaBoHoa);
            return boHoa;
        }

        // lấy danh sách bó hoa nổi bật
        public List<BoHoa> GetFeatured(int top = 8)
        {
            var list = new List<BoHoa>();
            string sql = @"
                SELECT b.*, dm.TenDanhMuc 
                FROM BoHoa b
                INNER JOIN DanhMuc dm ON b.MaDanhMuc = dm.MaDanhMuc
                WHERE b.DaXoa = 0 AND (b.Nhan = N'Bestseller' OR b.Nhan = N'Flash Sale' OR dm.TenDanhMuc LIKE N'%Bespoke%')
                ORDER BY b.MaBoHoa ASC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql);
            foreach (DataRow r in dt.Rows)
            {
                list.Add(MapRowToBoHoa(r));
            }
            return list;
        }

        // lấy danh sách bó hoa liên quan
        public List<BoHoa> GetRelated(int maDanhMuc, int currentId, int top = 4)
        {
            var list = new List<BoHoa>();
            string sql = @"
                SELECT TOP (8) b.*, dm.TenDanhMuc 
                FROM BoHoa b
                INNER JOIN DanhMuc dm ON b.MaDanhMuc = dm.MaDanhMuc
                WHERE b.DaXoa = 0 AND b.MaDanhMuc = @MaDanhMuc AND b.MaBoHoa <> @CurrentId
                ORDER BY b.SoLuotBan DESC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql,
                new SqlParameter("@MaDanhMuc", maDanhMuc),
                new SqlParameter("@CurrentId", currentId));
            foreach (DataRow r in dt.Rows)
            {
                list.Add(MapRowToBoHoa(r));
            }
            return list;
        }

        // lấy danh sách loài hoa trong bó hoa
        public List<LoaiHoa> GetFlowersInBouquet(int maBoHoa)
        {
            var list = new List<LoaiHoa>();
            string sql = @"
                SELECT lh.*, bhlh.SoLuongCanh, bhlh.VaiTroHoa
                FROM BoHoa_LoaiHoa bhlh
                INNER JOIN LoaiHoa lh ON bhlh.MaLoaiHoa = lh.MaLoaiHoa
                WHERE bhlh.MaBoHoa = @MaBoHoa
                ORDER BY bhlh.SoLuongCanh DESC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@MaBoHoa", maBoHoa));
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
                    HinhAnh = r["HinhAnh"] != DBNull.Value ? r["HinhAnh"].ToString() : "",
                    SoLuongCanh = Convert.ToInt32(r["SoLuongCanh"]),
                    VaiTroHoa = r["VaiTroHoa"].ToString()
                });
            }
            return list;
        }

        // lấy danh sách hình ảnh bó hoa
        public List<string> GetImagesForBouquet(int maBoHoa)
        {
            var list = new List<string>();
            string sql = "SELECT DuongDanAnh FROM HinhAnhBoHoa WHERE MaBoHoa = @MaBoHoa ORDER BY ThuTu ASC";
            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@MaBoHoa", maBoHoa));
            foreach (DataRow r in dt.Rows)
            {
                list.Add(r["DuongDanAnh"].ToString());
            }
            return list;
        }

        // thêm bó hoa vào csdl
        public int Insert(BoHoa b, Dictionary<int, int> flowerStems = null)
        {
            string sql = @"
                INSERT INTO BoHoa (MaDanhMuc, TenBoHoa, Slug, MoTaNgan, MoTaChiTiet, YNghiaTongThe, GiaGoc, GiaKhuyenMai, HinhAnhChinh, Nhan, KichThuoc, DipPhuHop, HuongDanBaoQuan, SoLuongTon, NgayTao)
                VALUES (@MaDanhMuc, @TenBoHoa, @Slug, @MoTaNgan, @MoTaChiTiet, @YNghiaTongThe, @GiaGoc, @GiaKhuyenMai, @HinhAnhChinh, @Nhan, @KichThuoc, @DipPhuHop, @HuongDanBaoQuan, @SoLuongTon, DATEADD(HOUR, 7, GETUTCDATE()));
                SELECT SCOPE_IDENTITY();";

            object newId = DatabaseHelper.ExecuteScalar(sql,
                new SqlParameter("@MaDanhMuc", b.MaDanhMuc),
                new SqlParameter("@TenBoHoa", b.TenBoHoa),
                new SqlParameter("@Slug", b.Slug),
                new SqlParameter("@MoTaNgan", b.MoTaNgan ?? ""),
                new SqlParameter("@MoTaChiTiet", b.MoTaChiTiet ?? ""),
                new SqlParameter("@YNghiaTongThe", b.YNghiaTongThe ?? ""),
                new SqlParameter("@GiaGoc", b.GiaGoc),
                new SqlParameter("@GiaKhuyenMai", (object)b.GiaKhuyenMai ?? DBNull.Value),
                new SqlParameter("@HinhAnhChinh", b.HinhAnhChinh ?? "/Content/images/rose.jpg"),
                new SqlParameter("@Nhan", (object)b.Nhan ?? DBNull.Value),
                new SqlParameter("@KichThuoc", b.KichThuoc ?? "Tiêu chuẩn"),
                new SqlParameter("@DipPhuHop", b.DipPhuHop ?? ""),
                new SqlParameter("@HuongDanBaoQuan", b.HuongDanBaoQuan ?? ""),
                new SqlParameter("@SoLuongTon", b.SoLuongTon)
            );

            int id = Convert.ToInt32(newId);

            if (flowerStems != null && flowerStems.Count > 0)
            {
                foreach (var kvp in flowerStems)
                {
                    string sqlRel = "INSERT INTO BoHoa_LoaiHoa (MaBoHoa, MaLoaiHoa, SoLuongCanh, VaiTroHoa) VALUES (@MaBoHoa, @MaLoaiHoa, @SoLuongCanh, N'Hoa chính')";
                    DatabaseHelper.ExecuteNonQuery(sqlRel,
                        new SqlParameter("@MaBoHoa", id),
                        new SqlParameter("@MaLoaiHoa", kvp.Key),
                        new SqlParameter("@SoLuongCanh", kvp.Value)
                    );
                }
            }

            return id;
        }

        // cập nhật thông tin bó hoa
        public bool Update(BoHoa b, Dictionary<int, int> flowerStems = null)
        {
            string sql = @"
                UPDATE BoHoa SET
                    MaDanhMuc = @MaDanhMuc,
                    TenBoHoa = @TenBoHoa,
                    Slug = @Slug,
                    MoTaNgan = @MoTaNgan,
                    MoTaChiTiet = @MoTaChiTiet,
                    YNghiaTongThe = @YNghiaTongThe,
                    GiaGoc = @GiaGoc,
                    GiaKhuyenMai = @GiaKhuyenMai,
                    HinhAnhChinh = @HinhAnhChinh,
                    Nhan = @Nhan,
                    KichThuoc = @KichThuoc,
                    DipPhuHop = @DipPhuHop,
                    HuongDanBaoQuan = @HuongDanBaoQuan,
                    SoLuongTon = @SoLuongTon
                WHERE MaBoHoa = @MaBoHoa";

            int rows = DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@MaBoHoa", b.MaBoHoa),
                new SqlParameter("@MaDanhMuc", b.MaDanhMuc),
                new SqlParameter("@TenBoHoa", b.TenBoHoa),
                new SqlParameter("@Slug", b.Slug),
                new SqlParameter("@MoTaNgan", b.MoTaNgan ?? ""),
                new SqlParameter("@MoTaChiTiet", b.MoTaChiTiet ?? ""),
                new SqlParameter("@YNghiaTongThe", b.YNghiaTongThe ?? ""),
                new SqlParameter("@GiaGoc", b.GiaGoc),
                new SqlParameter("@GiaKhuyenMai", (object)b.GiaKhuyenMai ?? DBNull.Value),
                new SqlParameter("@HinhAnhChinh", b.HinhAnhChinh),
                new SqlParameter("@Nhan", (object)b.Nhan ?? DBNull.Value),
                new SqlParameter("@KichThuoc", b.KichThuoc ?? "Tiêu chuẩn"),
                new SqlParameter("@DipPhuHop", b.DipPhuHop ?? ""),
                new SqlParameter("@HuongDanBaoQuan", b.HuongDanBaoQuan ?? ""),
                new SqlParameter("@SoLuongTon", b.SoLuongTon)
            );

            if (flowerStems != null)
            {
                DatabaseHelper.ExecuteNonQuery("DELETE FROM BoHoa_LoaiHoa WHERE MaBoHoa = @MaBoHoa", new SqlParameter("@MaBoHoa", b.MaBoHoa));
                foreach (var kvp in flowerStems)
                {
                    string sqlRel = "INSERT INTO BoHoa_LoaiHoa (MaBoHoa, MaLoaiHoa, SoLuongCanh, VaiTroHoa) VALUES (@MaBoHoa, @MaLoaiHoa, @SoLuongCanh, N'Hoa chính')";
                    DatabaseHelper.ExecuteNonQuery(sqlRel,
                        new SqlParameter("@MaBoHoa", b.MaBoHoa),
                        new SqlParameter("@MaLoaiHoa", kvp.Key),
                        new SqlParameter("@SoLuongCanh", kvp.Value)
                    );
                }
            }

            return rows > 0;
        }

        // xóa mềm bó hoa
        public bool DeleteSoft(int id)
        {
            string sql = "UPDATE BoHoa SET DaXoa = 1 WHERE MaBoHoa = @Id";
            return DatabaseHelper.ExecuteNonQuery(sql, new SqlParameter("@Id", id)) > 0;
        }

        private BoHoa MapRowToBoHoa(DataRow r)
        {
            return new BoHoa
            {
                MaBoHoa = Convert.ToInt32(r["MaBoHoa"]),
                MaDanhMuc = Convert.ToInt32(r["MaDanhMuc"]),
                TenDanhMuc = r.Table.Columns.Contains("TenDanhMuc") ? r["TenDanhMuc"].ToString() : "",
                TenBoHoa = r["TenBoHoa"].ToString(),
                Slug = r["Slug"].ToString(),
                MoTaNgan = r["MoTaNgan"].ToString(),
                MoTaChiTiet = r["MoTaChiTiet"].ToString(),
                YNghiaTongThe = r["YNghiaTongThe"].ToString(),
                GiaGoc = Convert.ToDecimal(r["GiaGoc"]),
                GiaKhuyenMai = r["GiaKhuyenMai"] != DBNull.Value ? (decimal?)Convert.ToDecimal(r["GiaKhuyenMai"]) : null,
                HinhAnhChinh = r["HinhAnhChinh"].ToString(),
                Nhan = r["Nhan"] != DBNull.Value ? r["Nhan"].ToString() : "",
                KichThuoc = r["KichThuoc"] != DBNull.Value ? r["KichThuoc"].ToString() : "",
                DipPhuHop = r["DipPhuHop"] != DBNull.Value ? r["DipPhuHop"].ToString() : "",
                HuongDanBaoQuan = r["HuongDanBaoQuan"] != DBNull.Value ? r["HuongDanBaoQuan"].ToString() : "",
                SoLuongTon = Convert.ToInt32(r["SoLuongTon"]),
                SoLuotXem = Convert.ToInt32(r["SoLuotXem"]),
                SoLuotBan = Convert.ToInt32(r["SoLuotBan"]),
                DaXoa = Convert.ToBoolean(r["DaXoa"]),
                NgayTao = Convert.ToDateTime(r["NgayTao"])
            };
        }
    }
}